From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wandb: 0.28.0 -> 0.28.1
Date: Thu, 16 Jul 2026 21:51:19 +0000
Message-ID: <542692.c4996924110@nixpkgs.nixlore.dev>
In-Reply-To: <542692@nixpkgs.nixlore.dev>
References: <542692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542692#issuecomment-4996924110
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have `pkgs.python3Packages.packaging` on your system by default?  I'm still getting
```
ModuleNotFoundError: No module named 'packaging'
```
when trying to run the `bin/wandb` executable.  I would guess that the review passed because the actual python package doesn't run `versionCheckHook`.
