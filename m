From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeroclaw: 0.5.1 -> 0.6.5
Date: Mon, 30 Mar 2026 10:03:07 +0000
Message-ID: <504655.rc3008788328@nixpkgs.nixlore.dev>
In-Reply-To: <504655.rc3006041516@nixpkgs.nixlore.dev>
References: <504655@nixpkgs.nixlore.dev> <504655.rc3006041516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504655#discussion_r3008788328
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeroclaw/package.nix b/pkgs/by-name/ze/zeroclaw/package.nix
> @@ -10,29 +10,34 @@
>    gitMinimal,
>    versionCheckHook,
>    nix-update-script,
> +  # makes zeroclaw-web overrideable
> +  npmDepsHash ? "sha256-RMiFoPj4cbUYONURsCp4FrNuy9bR1eRWqgAnACrVXsI=",

I described another way in the PRs description
