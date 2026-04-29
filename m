From: "skaphi" <skaphi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: 1.29.8 -> 2.0.1
Date: Wed, 29 Apr 2026 14:25:56 +0000
Message-ID: <512047.c4344640854@nixpkgs.nixlore.dev>
In-Reply-To: <512047@nixpkgs.nixlore.dev>
References: <512047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512047#issuecomment-4344640854
X-GitHub-Login: skaphi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jamesward I got this error when upgrading to 2.0.1

```
❯ kiro-cli
Could not start dynamically linked executable: /home/oskar/.local/share/kiro-cli/bun
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```

I'm running NixOS on WSL so a bit weird setup. But have you verified you are able to run latest version yourself?
