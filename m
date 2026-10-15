From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Thu, 15 Oct 2026 16:42:32 +0000
Message-ID: <557198.r5536104011@nixpkgs.nixlore.dev>
In-Reply-To: <557198@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#pullrequestreview-5536104011
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for packaging this and welcome to nixpkgs!
The package itself lgtm, and it looks like the latest changes also make the hash stable, when using `nixpkgs-review`.

The update script is somewhat complex to my liking. I think it would be better to call [`nix-update`](https://github.com/Mic92/nix-update/) (this would take care of updating the version and hashes) and then if the version changed set the js tag.
