From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Wed, 13 May 2026 21:18:26 +0000
Message-ID: <519655.rc3237508831@nixpkgs.nixlore.dev>
In-Reply-To: <519655.patch.66c4d68dc70a@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev> <519655.patch.66c4d68dc70a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#discussion_r3237508831
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -16,7 +16,9 @@
> 
> -- Create the first release note entry in this section!
> +- [services.bazarr](#opt-services.bazarr.enable) now disables Bazarr's built-in
> +  analytics and auto-update by default. Both can be re-enabled via
> +  [`services.bazarr.settings`](#opt-services.bazarr.settings).

Tbh I don't see why this would be "backwards incompatible". I'd say we can move this to "Other Notable Changes" instead.
