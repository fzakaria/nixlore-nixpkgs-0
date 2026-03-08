From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hicolor-icon-theme: add patch to support 1024x1024 resolution
Date: Sun, 08 Mar 2026 17:23:42 +0000
Message-ID: <497432.c4019601558@nixpkgs.nixlore.dev>
In-Reply-To: <497432@nixpkgs.nixlore.dev>
References: <497432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497432#issuecomment-4019601558
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just tested in gnome's app thing as well as using anyrun, they both work fine. (but really the application shouldn't matter now that it's not a question of supporting pixmaps or not)

The one thing is that the icon cache is a little weird on nixos and sometimes the icon cache doesn't update when you first install stuff, I had to log out and back in to see the change reflected in this case. But that's an unrelated issue. Does doing that help at all in your case?
