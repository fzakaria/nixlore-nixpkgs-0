From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 149.0-1 -> 149.0.2-2
Date: Fri, 17 Apr 2026 12:44:40 +0000
Message-ID: <508051.rc3100349824@nixpkgs.nixlore.dev>
In-Reply-To: <508051.patch.c74b019541c0@nixpkgs.nixlore.dev>
References: <508051@nixpkgs.nixlore.dev> <508051.patch.c74b019541c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508051#discussion_r3100349824
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librewolf-unwrapped/package.nix b/pkgs/by-name/li/librewolf-unwrapped/package.nix
> @@ -48,5 +48,5 @@ in
>  }).override
>    {
>      crashreporterSupport = false;
> -    enableOfficialBranding = false;
> +    enableOfficialBranding = true;

Why was this changed?
