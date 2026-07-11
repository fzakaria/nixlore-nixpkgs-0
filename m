From: "nelind3" <nelind3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/{etc-overlay, avahi}: avahi does not start under immutable /etc
Date: Sat, 11 Jul 2026 20:58:11 +0000
Message-ID: <539763.c4948735850@nixpkgs.nixlore.dev>
In-Reply-To: <539763@nixpkgs.nixlore.dev>
References: <539763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539763#issuecomment-4948735850
X-GitHub-Login: nelind3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is of course all under the assumption that avahi actually does require `/etc/avahi` to be writeable at runtime. Otherwise the `.keep` hack is probably a cleaner fix
