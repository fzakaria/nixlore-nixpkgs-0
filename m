From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Tue, 13 Jan 2026 09:13:53 +0000
Message-ID: <479368.c3743092952@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3743092952
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering the Nix expression for the *current* release of the launcher, I'd merge this as it is now.
But probably it will [require more dependencies](https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3740384893) after it can launch the actual game and the package has to be changed, and I'm not entirely sure if auto updates will break the launcher.

I think a fair decision could be waiting out the remaining 6 hours, making sure the package can launch the game and then merge it. I don't want to delay it by waiting for the next release to check if auto update doesn't break the launcher as many of us are excited to play it :)

> btw if this wont get merged before the release you can just do this, this worked for me: https://gist.github.com/karol-broda/e777b502db6f6e066fd1c1e8596b5736
> 
> maybe copy the file from this pr instead of from the gist idk

Alternatively if you're using flakes, [this](https://discourse.nixos.org/t/including-nixpkgs-prs-for-your-system-has-never-been-easier/65724) is also an option.
