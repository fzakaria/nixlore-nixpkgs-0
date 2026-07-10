From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typesense: 29.0 -> 30.2; python3Packages.typesense: 1.3.0 -> 2.0.0
Date: Fri, 10 Jul 2026 14:53:25 +0000
Message-ID: <503394.c4936572004@nixpkgs.nixlore.dev>
In-Reply-To: <503394@nixpkgs.nixlore.dev>
References: <503394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503394#issuecomment-4936572004
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin still seems to spin with this repeating in the output:

```
sh: ps: command not found
sh: sysctl: command not found
```

This strikes me as an upstream issue, perhaps file an issue upstream and disable the check?
