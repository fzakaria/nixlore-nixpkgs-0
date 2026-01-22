From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: don't define `passthru.updateScript`
Date: Thu, 22 Jan 2026 19:47:05 +0000
Message-ID: <482782.r3694273095@nixpkgs.nixlore.dev>
In-Reply-To: <482782@nixpkgs.nixlore.dev>
References: <482782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482782#pullrequestreview-3694273095
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I noticed that we do see more of our plugins in the update log recently with updated naming/versioning, though. Just right now they are looking at stable releases instead of unstable. https://nixpkgs-update-logs.nix-community.org/vimPlugins.heirline-nvim/2026-01-16.log 

Was wondering if it just required us updating the update strategy for generated plugins to use branch strategy?

Reviewed-by: khaneliman <khaneliman@users.noreply.github.com>
