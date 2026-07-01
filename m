From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/workflows: Remove 25.11 workflows
Date: Wed, 01 Jul 2026 12:01:03 +0000
Message-ID: <537382.rc3505677827@nixpkgs.nixlore.dev>
In-Reply-To: <537382.rc3505668886@nixpkgs.nixlore.dev>
References: <537382@nixpkgs.nixlore.dev> <537382.rc3505668886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537382#discussion_r3505677827
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -474,7 +474,7 @@ in
>    */
>    oldestSupportedRelease =
>      # Update on master only. Do not backport.
> -    2511;
> +    2605;

oh, I didn't notice the automated backport label creation. I'll split this out.
