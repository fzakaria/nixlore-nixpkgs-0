From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: Appears as "electron" After Launch
Date: Wed, 01 Apr 2026 12:47:20 +0000
Message-ID: <505078.c4169858220@nixpkgs.nixlore.dev>
In-Reply-To: <505078@nixpkgs.nixlore.dev>
References: <505078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505078#issuecomment-4169858220
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if this is caused by electron 41, a workaround should be setting the electron version to the one obsidian expects:
```nix
obsidian.override { electron = pkgs.electron_39; }
```
i don't really have the time to deal with this issue right now due to exams and am very grateful for your contributions and diagnosis, thank you very much to everyone in this thread <3
