From: "tcoenraad" <tcoenraad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird: 0.83.2 -> 0.84.1
Date: Wed, 02 Dec 2026 03:58:58 +0000
Message-ID: <589389.c7334434855@nixpkgs.nixlore.dev>
In-Reply-To: <589389@nixpkgs.nixlore.dev>
References: <589389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589389#issuecomment-7334434855
X-GitHub-Login: tcoenraad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR got closed by an accidental force-push of a history-less commit, sorry for the noise. Leaving the update to #595954 (r-ryantm, 0.83.2 -> 0.84.0); master already has 0.83.2 via #591047.

FYI for that PR: 0.84.1 is out with two management fixes only; go.mod/go.sum and the pnpm lockfile are unchanged, so bumping it only needs the new src hash (sha256-M1ATAwUM9JAXXzX8zjlfOs4r7cIto287rXYOgoWnxkM=). I also checked the 0.84.0 CLI flag/env changes against the NixOS module: no module changes are needed.
