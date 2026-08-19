From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 19 Aug 2026 14:15:00 +0000
Message-ID: <547171.rc3813771057@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3786230589@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3786230589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3813771057
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-vars/README.md b/pkgs/by-name/ni/nixos-vars/README.md
> @@ -0,0 +1,287 @@
> +# Vars
> +
> +NixOS-vars (final name TBD!) is meant to provide a unified interface secret handling tools like [agenix](https://github.com/ryantm/agenix) and [sops-nix](https://github.com/mic92/sops-nix) can plug into. This document is meant to explain the design ideas behind this project, together with its current state and the interface that's currently available. I come from a mathematics background, so I'm a bit too used to overusing the royal "we" :p

Fair enough! I rewrote that sentence to try to avoid implying integration with the existing tools is within the scope of this PR.
