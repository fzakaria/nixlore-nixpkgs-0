From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut2004: init at OldUnreal patch 3374-preview-23
Date: Wed, 20 May 2026 14:26:25 +0000
Message-ID: <519077.c4499385593@nixpkgs.nixlore.dev>
In-Reply-To: <519077@nixpkgs.nixlore.dev>
References: <519077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519077#issuecomment-4499385593
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding a `.desktop` entry would be awesome.

@gileri: I extracted the 16x16/32x32/64x64 icons from the `.ico` shipped in the iso.  
Unfortunately there is no vector image.

```bash
cat .nix-profile/share/applications/ut2004.desktop 
[Desktop Entry]
Categories=Game
Comment=Unreal Tournament 2004 with the OldUnreal patch 3374-preview-17
Exec=ut2004
Icon=ut2004
Name=Unreal Tournament 2004
Type=Application
Version=1.5
```
