From: "justkrysteq" <justkrysteq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zennotes-desktop: init at 2.3.0
Date: Mon, 15 Jun 2026 09:14:38 +0000
Message-ID: <531832.rc3412324832@nixpkgs.nixlore.dev>
In-Reply-To: <531832.rc3411145576@nixpkgs.nixlore.dev>
References: <531832@nixpkgs.nixlore.dev> <531832.rc3411145576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531832#discussion_r3412324832
X-GitHub-Login: justkrysteq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zennotes-desktop/release-data.json b/pkgs/by-name/ze/zennotes-desktop/release-data.json

Initially it was there to make the package easier to update because I have a script to fetch that data and I used the same file for the server version, which isn't going to be the case here. I was a bit inspired by [this](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/jo/joplin-desktop/release-data.json).

I can remove the JSON and put those values in the Nix file if that's better. Then I think we could solve updating via `nix-update-script`.
