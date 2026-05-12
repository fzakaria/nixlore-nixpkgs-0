From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic: remove unnecessary dependency of cosmic-session.target on xdg-desktop-autostart.target
Date: Tue, 12 May 2026 14:34:35 +0000
Message-ID: <519447.c4431575360@nixpkgs.nixlore.dev>
In-Reply-To: <519447@nixpkgs.nixlore.dev>
References: <519447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519447#issuecomment-4431575360
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

XDG autostart still works after this removal. Tested it by rebasing #519448 on top of this PR's HEAD and it works just fine.
