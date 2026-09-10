From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tdarr: add missing options, fix major propagation bug
Date: Thu, 10 Sep 2026 13:48:58 +0000
Message-ID: <506201.c5619743500@nixpkgs.nixlore.dev>
In-Reply-To: <506201@nixpkgs.nixlore.dev>
References: <506201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506201#issuecomment-5619743500
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was my attempt to try and wrangle the nodes into behaving with a deterministic config. Every time they launch they were overwriting any previously written configs that didn't already exist within tdarr's database. The script just waits for the node to come online and forces the config in via the API.

Tdarr has been very annoying to wrangle, I have literally no clue how else to go about this.
