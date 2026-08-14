From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 14 Aug 2026 18:23:50 +0000
Message-ID: <547171.rc3786230589@nixpkgs.nixlore.dev>
In-Reply-To: <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3786230589
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-vars/README.md b/pkgs/by-name/ni/nixos-vars/README.md
> @@ -0,0 +1,287 @@
> +# Vars
> +
> +NixOS-vars (final name TBD!) is meant to provide a unified interface secret handling tools like [agenix](https://github.com/ryantm/agenix) and [sops-nix](https://github.com/mic92/sops-nix) can plug into. This document is meant to explain the design ideas behind this project, together with its current state and the interface that's currently available. I come from a mathematics background, so I'm a bit too used to overusing the royal "we" :p

This sentence is bit confusing, because you name agenix and sops-nix, and say it unifies secret handling tools like agenix and sops.nix. This sounds like you put a layer on top, which in the end uses agenix or sops.nix. But from what I see, this project doesn't do that. You have to reimplement agenix or sops.nix here, or am I mistaking? 

For example if you would be able to interact with agenix. I'm missing something like this in you example:https://github.com/mrVanDalo/nixos-artifacts-agenix/blob/main/modules/store.nix#L11

which  extracts `vars.generators` and renders `age.secrets`.
