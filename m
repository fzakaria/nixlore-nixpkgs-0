From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminusdb: 12.0.2 -> 12.0.4
Date: Tue, 03 Mar 2026 19:07:38 +0000
Message-ID: <489365.rc2880001180@nixpkgs.nixlore.dev>
In-Reply-To: <489365.rc2879876050@nixpkgs.nixlore.dev>
References: <489365@nixpkgs.nixlore.dev> <489365.rc2879876050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489365#discussion_r2880001180
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminusdb/tests.nix b/pkgs/by-name/te/terminusdb/tests.nix
> @@ -22,15 +22,6 @@ buildNpmPackage {
>    npmDepsHash = "sha256-vNafxS19++AszhcYTw1jnfI4HMUyy5lOgKvjHHcGpWg=";

Yep, thanks, I forgot to run the `passthru.tests`, and their OfBorg jobs all stalled (apparently). I've added the correct hash in the latest version, but note there's some (presumably transient) problem with the GitHub Actions run https://github.com/NixOS/nixpkgs/actions/runs/22638404216
