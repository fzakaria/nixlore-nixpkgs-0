From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 01 Sep 2026 01:33:58 +0000
Message-ID: <557896.rc3899966960@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.3a5030e3569b@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.3a5030e3569b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3899966960
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -203,13 +203,20 @@
> [...]
> +  The Swift packaging has been rewritten.
> +
>  ## Nixpkgs Library {#sec-nixpkgs-release-26.11-lib}
> 
>  ### Breaking changes {#sec-nixpkgs-release-26.11-lib-breaking}
> 
>  - `fittrackee` 1.0.0 now requires postgres with postgis. The [upgrade guide](https://docs.fittrackee.org/en/upgrading-to-1.0.0.html) has steps to prepare for this upgrade.
> +- `swift` is no longer wrapped.

This is `Nixpkgs library` section. Does it belong here? (The entry above also seems misplaced.)
