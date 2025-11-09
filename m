From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: Allow specialArgs to be passed
Date: Sun, 09 Nov 2025 18:10:28 +0000
Message-ID: <442886.r3440228538@nixpkgs.nixlore.dev>
In-Reply-To: <442886@nixpkgs.nixlore.dev>
References: <442886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442886#pullrequestreview-3440228538
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`specialArgs` is actively anti-modular, but for some code bases modularity is not a concern.
It's unfortunate that this creates non-modular habits, making code in the ecosystem harder to reuse, but that harm is already done.

Reviewed-by: roberth <roberth@users.noreply.github.com>
