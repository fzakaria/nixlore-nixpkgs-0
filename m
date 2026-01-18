From: "swagtop" <swagtop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sun, 18 Jan 2026 14:43:10 +0000
Message-ID: <479368.c3765367103@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3765367103
X-GitHub-Login: swagtop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this is also happening for you guys, but on my own flake it seems that the launcher has stopped caring about the version of launcher that is provided by Nix, and is updating itself independently somehow.

https://github.com/user-attachments/assets/eedaf5e8-49d9-4c0b-ad10-132317e81723

Here I'm checking the version of the derivation I'm running, versus the version the launcher itself is specifying. I think they may have changed how it auto updates, so constant hash checking and updating may not be necessary anymore.

It should be said that my derivation is based on the flatpak download, not sure if the same thing is happening for the zip version.
