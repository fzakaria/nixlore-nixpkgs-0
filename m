From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] [Backport release-25.11] Gnome updates 2026-02-14
Date: Mon, 30 Mar 2026 11:22:17 +0000
Message-ID: <495324.c4154248219@nixpkgs.nixlore.dev>
In-Reply-To: <495324@nixpkgs.nixlore.dev>
References: <495324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495324#issuecomment-4154248219
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there! Sorry for the delay. My commit (96039667f40b4f16b8ee1d71b1cb9b283d6abdaf) is not needed for 25.11 because 25.11 is still using wireplumber 0.5.12 (https://search.nixos.org/packages?channel=25.11&query=wireplumber) and the bug only happens with wireplumber 0.5.13. But if you need to cherry-pick it to make the bot happy, I don't see a problem with it!

EDIT: another thing I noticed is that you didn't cherry-pick the changes I made to the gnome-settings-daemon and gnome-control-center. Is there any specific reason for this?
