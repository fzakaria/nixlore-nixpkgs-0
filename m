From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openclaw: 2026.5.7 -> 2026.5.12
Date: Tue, 19 May 2026 16:07:11 +0000
Message-ID: <521248.rc3267772688@nixpkgs.nixlore.dev>
In-Reply-To: <521248@nixpkgs.nixlore.dev>
References: <521248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521248#discussion_r3267772688
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnpm-fixup-state-db/src/index.ts b/pkgs/by-name/pn/pnpm-fixup-state-db/src/index.ts

This is odd. We specifically disable side effects cache, as they are usually platform dependent. See https://github.com/NixOS/nixpkgs/blob/bd66ac769a1d0f21c746456b19eb0b1bbcb3ca35/pkgs/build-support/node/fetch-pnpm-deps/default.nix#L131

I wonder if something is wrong about the environment variable name here. Corresponding setting is documented here: https://pnpm.io/settings#sideeffectscache
