From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logrotate: Enable tests
Date: Thu, 06 Nov 2025 08:17:30 +0000
Message-ID: <458969.c3495777091@nixpkgs.nixlore.dev>
In-Reply-To: <458969@nixpkgs.nixlore.dev>
References: <458969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458969#issuecomment-3495777091
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
> nix why-depends --derivation .#legacyPackages.aarch64-darwin.darwin.linux-builder .#legacyPackages.aarch64-darwin.logrotate
'git+file:///home/tobim/n/nixpkgs#legacyPackages.aarch64-darwin.darwin.linux-builder' does not depend on 'git+file:///home/tobim/n/nixpkgs#legacyPackages.aarch64-darwin.logrotate'
```
:thinking:
