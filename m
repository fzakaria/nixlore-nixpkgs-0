From: "headblockhead" <headblockhead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vanilla-wiiu: init at 0-unstable-2026-09-22
Date: Sun, 02 Aug 2026 22:53:36 +0000
Message-ID: <479026.c5160734609@nixpkgs.nixlore.dev>
In-Reply-To: <479026@nixpkgs.nixlore.dev>
References: <479026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479026#issuecomment-5160734609
X-GitHub-Login: headblockhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I had a look, and I don't _think_ (but do correct me if I'm wrong) there's any precedent for specify polkit rules as part of a package's output, which I suppose makes sense.

In my opinion, the polkit rules would likely be best placed somewhere like a theoretical `programs.vanilla.[something]` NixOS module option, similar to how `programs.steam` handles opening the firewall, which falls outside of the scope of this PR.
