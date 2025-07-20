From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "GIMP crashed with a fatal error: fatal error: Segmentation fault" when trying to pick a text outline color
Date: Sun, 20 Jul 2025 19:14:40 +0000
Message-ID: <426793.c3094716764@nixpkgs.nixlore.dev>
In-Reply-To: <426793@nixpkgs.nixlore.dev>
References: <426793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426793#issuecomment-3094716764
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar paging as maintainer of GIMP. It seems [this commit](https://gitlab.gnome.org/GNOME/gimp/-/commit/1685c86af5d6253151d0056a9677ba469ea10164) fixes the aforementioned issue. Is it possible to consider adding it as a patch to the current derivation until a proper release with the fix is pushed? Seems it didn't make it into 3.1.2 which is the current marked release, hence why I think a patch approach seems to be the only way.

@MattheDev53 You could maybe take advice from [this comment](https://gitlab.gnome.org/GNOME/gimp/-/issues/14047#note_2446242) for an alternative way to do outlines. It might also be possible for you to perform an override for your own configuration so that it wont crash, using the commit I linked above.
