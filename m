From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput: 1.29.2 -> 1.31.1
Date: Fri, 08 May 2026 06:43:32 +0000
Message-ID: <493438.c4404142033@nixpkgs.nixlore.dev>
In-Reply-To: <493438@nixpkgs.nixlore.dev>
References: <493438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493438#issuecomment-4404142033
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `wlroots_0_18` didn't survive this update, apparently:
  https://hydra.nixos.org/build/328382539/nixlog/1/tail
  /cc maintainers: @wineee @doronbehar
  The default wlroots is 0.20 and builds fine.
