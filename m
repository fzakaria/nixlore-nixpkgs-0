From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach, firefox: apply RFC169 terminology
Date: Tue, 01 Sep 2026 23:43:45 +0000
Message-ID: <558621.rc3909445897@nixpkgs.nixlore.dev>
In-Reply-To: <558621.patch.cf6a014d171b@nixpkgs.nixlore.dev>
References: <558621@nixpkgs.nixlore.dev> <558621.patch.cf6a014d171b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558621#discussion_r3909445897
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -148,6 +146,16 @@
> [...]
> +- `buildMozillaMach` is now using `enable<feature>` and `with<dependency>`
> +  terminology from RFC 169 and the `wrapFirefox` and `wrapThunderbird` functions
> +  check for these new attribute names on the passed package.
> +  The `privacySupport` function argument has been replaced by multiple
> +  granular options corresponding to individual features: `enableDataReporting`,
> +  `enableLocation`, `enableWebRTC`.
> +  The `requireSigning` and `allowAddonSideload` functin arguments moved from
> +  the outter to the inner function and were renamed to `enableAddonSigning` and

outer
