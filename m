From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_48_=E2=86=92_49?=
Date: Thu, 30 Oct 2025 10:52:31 +0000
Message-ID: <440720.c3467335378@nixpkgs.nixlore.dev>
In-Reply-To: <440720@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720#issuecomment-3467335378
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should have a new `staging-next` cycle in a few days, and I wonder &ndash; maybe it would be good to have this GNOME upgrade in it already (and continue this fixing during `staging-next`).  Otherwise we risk it getting into nixpkgs master only a couple days before releasing NixOS 25.11, which I'd find not great.

EDIT: or get at least the mass-rebuild parts into that staging-next iteration, as currently you have
> Rebuild: linux 48589, darwin 31935
