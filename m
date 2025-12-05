From: "AmethystNightshade" <AmethystNightshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 05 Dec 2025 12:25:10 +0000
Message-ID: <446307.c3616692413@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3616692413
X-GitHub-Login: AmethystNightshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just remembered that it soft fails [here](https://github.com/TornaxO7/nixpkgs/blob/c70add82c406bb94598d31440cc2df824fb3ed9c/nixos/modules/services/security/crowdsec.nix#L487) for me as it explicitly checks for sudo, and i have sudo-rs as my sudo. i have not had any issues when i manually do that step with sudo-rs.
