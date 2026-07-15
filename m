From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robot-descriptions: 2.0.0 -> 3.0.0
Date: Wed, 15 Jul 2026 13:30:30 +0000
Message-ID: <542045.c4981136175@nixpkgs.nixlore.dev>
In-Reply-To: <542045@nixpkgs.nixlore.dev>
References: <542045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542045#issuecomment-4981136175
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also still have rich 15 issue. 
It looks like this is because nixpkgs-review does not have the fix yet:
```
[nix-shell:~/.cache/nixpkgs-review/pr-542045]$ grep rich nixpkgs/pkgs/development/python-modules/viser/default.nix 
  rich,
    rich
```
