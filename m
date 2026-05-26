From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Tue, 26 May 2026 22:49:18 +0000
Message-ID: <454333.rc3307310891@nixpkgs.nixlore.dev>
In-Reply-To: <454333.rc3307049590@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev> <454333.rc3307049590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#discussion_r3307310891
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix

> and the patch information doesn't need to be in the purl itself.

I tried to express this carefully, but apparently failed.

>> Should patches be included in `purls` too?

I think I got confused with the list of `purls`, and thinking about the aggregation of the PURLs of a given component. In this case, I'm thinking about the fact we would be missing PURLs for the patches. Though they are vendored for `jq`, it would be more relevant for `fetchpatch`'d patches.
