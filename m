From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutter: 49.1.1 -> 49.2
Date: Thu, 27 Nov 2025 13:47:47 +0000
Message-ID: <464927.c3585961291@nixpkgs.nixlore.dev>
In-Reply-To: <464927@nixpkgs.nixlore.dev>
References: <464927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464927#issuecomment-3585961291
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too noticed this annoying language input bug! And I too went ahead and only patched `mutter`. However indeed it'd be more correct to update them all together. Thankfully, the list of updates in this NEWS file:

https://download.gnome.org/teams/releng/49.2/NEWS

Has helped me run a series of `nix-update` commands that are now part of this PR:

- https://github.com/NixOS/nixpkgs/pull/465604
