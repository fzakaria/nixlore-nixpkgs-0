From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [staging-next] Qt 6.10
Date: Thu, 16 Oct 2025 06:10:40 +0000
Message-ID: <449572.c3409325709@nixpkgs.nixlore.dev>
In-Reply-To: <449572@nixpkgs.nixlore.dev>
References: <449572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449572#issuecomment-3409325709
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this is what broke `obs-studio`:
https://hydra.nixos.org/build/309918659
```
  Target "obs-studio" links to:

    Qt::GuiPrivate

  but the target was not found.  Possible reasons include: [...]
```

/cc the staging-next PR #449539 and obs maintainers: @jb55 @materusPL @fpletz
