From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/{etc-overlay, avahi}: avahi does not start under immutable /etc
Date: Sat, 19 Sep 2026 21:00:49 +0000
Message-ID: <539763.c5745269366@nixpkgs.nixlore.dev>
In-Reply-To: <539763@nixpkgs.nixlore.dev>
References: <539763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539763#issuecomment-5745269366
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is of course all under the assumption that avahi actually does require `/etc/avahi` to be writeable at runtime. Otherwise the `.keep` hack is probably a cleaner fix

The .keep hack sadly doesn't work. I get the same errors.
