From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Mon, 11 Aug 2025 16:37:36 +0000
Message-ID: <428076.rc2267390019@nixpkgs.nixlore.dev>
In-Reply-To: <428076.rc2266499306@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev> <428076.rc2266499306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#discussion_r2267390019
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -14,6 +14,10 @@
> 
> +- `nixVersions.nix_2_3` has been dropped because it was insecure and unmaintained.

> Should this also mention `nixVersions.minimum`, which has also been removed?

If we mention it, it should be mentioned in the part about raising minver - because that's the reason we removed it. The concept doesn't work anymore with the new minver.

But I think `nixVersions.minimum` is very likely just useful as a nixpkgs-internal thing, to be able to automatically reference that minver-version in tests. So I don't think we need to add it to the release notes.
