From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/{etc-overlay, avahi}: avahi does not start under immutable /etc
Date: Sat, 11 Jul 2026 20:39:26 +0000
Message-ID: <539763.c4948683061@nixpkgs.nixlore.dev>
In-Reply-To: <539763@nixpkgs.nixlore.dev>
References: <539763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539763#issuecomment-4948683061
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't now much about avahi but the way to go for this would be to use a tool like [preservation](https://github.com/nix-community/preservation) to bind-mount (or symlink) the paths avahi wants to/needs to write to to some writable location.
