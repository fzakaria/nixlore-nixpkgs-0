From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: drop packages unmaintained upstream
Date: Fri, 02 Jan 2026 07:21:52 +0000
Message-ID: <476061.rc2656987942@nixpkgs.nixlore.dev>
In-Reply-To: <476061.patch.0e01530cff2a@nixpkgs.nixlore.dev>
References: <476061@nixpkgs.nixlore.dev> <476061.patch.0e01530cff2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476061#discussion_r2656987942
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -332,6 +335,7 @@ mapAliases {
>    awesome-4-0 = throw "'awesome-4-0' has been renamed to/replaced by 'awesome'"; # Converted to throw 2025-10-27
>    awf = throw "'awf' has been removed as the upstream project was archived in 2021"; # Added 2025-10-03
>    axmldec = throw "'axmldec' has been removed as it was broken and unmaintained for 8 years"; # Added 2025-05-17
> +  backdown = throw "'backdown' has been removed, as it has been unmaintained since september 2024";

Probably too near; found 6 consumers
