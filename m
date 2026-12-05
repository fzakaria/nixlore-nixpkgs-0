From: "shinbunbun" <shinbunbun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copybara: 20261026 -> 20261116
Date: Sat, 05 Dec 2026 08:08:08 +0000
Message-ID: <590858.r6201580488@nixpkgs.nixlore.dev>
In-Reply-To: <590858@nixpkgs.nixlore.dev>
References: <590858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590858#pullrequestreview-6201580488
X-GitHub-Login: shinbunbun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since doInstallCheck is now true on Darwin, the install check fails on macOS. Could you take a look?

```
copybara> Did not find version 20261116 in the output of the command .../bin/copybara version
copybara> SEVERE: /var/empty/Library: Operation not permitted (command args: [version])
copybara> java.nio.file.FileSystemException: /var/empty/Library: Operation not permitted
```

Environment:
- aarch64-darwin, macOS 26.6.2
- Nix 2.34.9 (multi-user daemon)
- nixpkgs: 4cad08fc5c8e68b924c3ea1dfc4c8b0e2f75f363
