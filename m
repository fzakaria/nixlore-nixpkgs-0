From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcap: use new upstream source
Date: Mon, 02 Nov 2026 02:08:17 +0000
Message-ID: <581377.r5731340171@nixpkgs.nixlore.dev>
In-Reply-To: <581377@nixpkgs.nixlore.dev>
References: <581377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581377#pullrequestreview-5731340171
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

took a look at the sources, they appear identical. looks good pending the one nit below.

(it *feels* like the update script could be simplified, but i can't figure out how to make nix-update handle versions correctly, so i think this is fine)

backporting should also be fine; rebuilds get batched as part of the staging cycle anyway so it's not a concern.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
