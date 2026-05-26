From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Tue, 26 May 2026 21:47:12 +0000
Message-ID: <454333.rc3307049590@nixpkgs.nixlore.dev>
In-Reply-To: <454333.patch.8478c2384ba1@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev> <454333.patch.8478c2384ba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#discussion_r3307049590
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix

Should patches be included in `purls` too? After all, these are things that have *some* form of provenance, and materially change the results for a given package.

(Adding more weight to my understanding that `${...}.meta.purl` should be encoding the resulting derivation...)
