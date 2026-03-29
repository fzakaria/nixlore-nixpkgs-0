From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeroclaw: 0.5.1 -> 0.6.5
Date: Sun, 29 Mar 2026 11:12:20 +0000
Message-ID: <504655.rc3006041516@nixpkgs.nixlore.dev>
In-Reply-To: <504655.patch.7f4554ab5cf9@nixpkgs.nixlore.dev>
References: <504655@nixpkgs.nixlore.dev> <504655.patch.7f4554ab5cf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504655#discussion_r3006041516
X-GitHub-Login: drupol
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

I don't think this is the right way to do things.
