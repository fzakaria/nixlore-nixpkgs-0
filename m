From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: limit the amount of build cores
Date: Thu, 25 Sep 2025 14:58:04 +0000
Message-ID: <446056.c3334605036@nixpkgs.nixlore.dev>
In-Reply-To: <446056@nixpkgs.nixlore.dev>
References: <446056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446056#issuecomment-3334605036
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I'm not sure who to contact here, but the only one I know who's actively working on Zig stuff is @RossComputerGuy — it seems that the Zig build hook currently doesn't specify the `-j` flag at all so `NIX_BUILD_CORES` is being completely ignored in Zig builds right now AFAICT. Should we add that to the hook in a separate PR?
