From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jellyfin-media-player
Date: Thu, 28 Aug 2025 10:21:17 +0000
Message-ID: <437865.c3232896897@nixpkgs.nixlore.dev>
In-Reply-To: <437865@nixpkgs.nixlore.dev>
References: <437865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437865#issuecomment-3232896897
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because qtwebkit 5 is EOL and, as you can see from the output, has vulnerabilities. Jellyfin Media Player has a branch that uses qt 6 and with it qtwebkit 6, but this hasn't materialized in a release so far. So your options are to either remove Jellyfin Media Player (it's what I did) or permit the insecure package like your output states.
