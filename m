From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "wireplumber: 0.5.12 -> 0.5.13"
Date: Thu, 22 Jan 2026 18:15:30 +0000
Message-ID: <482761.c3785960542@nixpkgs.nixlore.dev>
In-Reply-To: <482761@nixpkgs.nixlore.dev>
References: <482761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482761#issuecomment-3785960542
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But it's multiple things needing fixing (https://gitlab.gnome.org/GNOME/libgnome-volume-control/-/merge_requests/31#note_2650416), no full patch yet, and meanwhile we're crashing user settings whenever the Bluetooth device connects, potentially having users loose data, simply by powering on your already-paired Bluetooth device in some cases.

It's a pretty drastic bug, we don't really need the new version of wireplumber to fix some other bugs, so the revert should be a no-brainer.
