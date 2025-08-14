From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tailwindcss_4: build from source
Date: Thu, 14 Aug 2025 13:20:34 +0000
Message-ID: <428572.rc2276618881@nixpkgs.nixlore.dev>
In-Reply-To: <428572.patch.e0dc4f124da6@nixpkgs.nixlore.dev>
References: <428572@nixpkgs.nixlore.dev> <428572.patch.e0dc4f124da6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428572#discussion_r2276618881
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
> @@ -10,7 +10,7 @@
>    npm-lockfile-fix,
>    nix-update-script,
>    brotli,
> -  tailwindcss_3,
> +  tailwindcss_4,

Are you sure this isn't a breaking change?  If anything it should be in its own commit
