From: "gaerfield" <gaerfield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bruno: nixpkgs version looks different compared to downloaded appimage
Date: Tue, 20 Jan 2026 19:42:53 +0000
Message-ID: <479819.c3774632743@nixpkgs.nixlore.dev>
In-Reply-To: <479819@nixpkgs.nixlore.dev>
References: <479819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479819#issuecomment-3774632743
X-GitHub-Login: gaerfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AppImage v3 is built on top of closed source that is going to be open sourced who knows when (theres indeed no time schedule for it). *sigh - as much as I like bruno, thats sloppy IMO (see https://github.com/usebruno/bruno/issues/6860#issuecomment-3774219667).
It does not fully explain the bug with the dialog, as this came in in 2.5.x. But I guess, they started building AppImages already before v3 using the closed source.
It seems that your suggestion of a bruno-bin package in https://github.com/NixOS/nixpkgs/issues/479819#issuecomment-3761281403 is a valid solution for the time being. Or I simply accept for now that I need to download Brunos AppImage. Setting up a bruno-bin for a single user seems to be a bit of an overkill for a single user 😉
