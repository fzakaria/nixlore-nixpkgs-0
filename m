From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/run0: switch to run0-sudo-shim
Date: Sun, 14 Jun 2026 15:44:48 +0000
Message-ID: <531696.rc3409801795@nixpkgs.nixlore.dev>
In-Reply-To: <531696.rc3409784200@nixpkgs.nixlore.dev>
References: <531696@nixpkgs.nixlore.dev> <531696.rc3409784200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531696#discussion_r3409801795
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -73,5 +73,5 @@
>  
>  ### Additions and Improvements {#sec-nixpkgs-release-26.11-lib-additions-improvements}
>  
> -- Create the first release note entry in this section!
> +- `security.run0.enableSudoAlias` now uses the `run0-sudo-shim` instead of a shell-script to improve compatibility.

i knew something was off with that, but i stopped searching at the `nixos/doc` level lol. ig i should fuzzy find more often :)
