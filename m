From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: drop packages unmaintained upstream
Date: Fri, 02 Jan 2026 07:14:32 +0000
Message-ID: <476061.rc2656980746@nixpkgs.nixlore.dev>
In-Reply-To: <476061.patch.0e01530cff2a@nixpkgs.nixlore.dev>
References: <476061@nixpkgs.nixlore.dev> <476061.patch.0e01530cff2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476061#discussion_r2656980746
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -448,12 +455,15 @@ mapAliases {
> [...]
>    clipbuzz = throw "clipbuzz has been removed, as it does not build with supported Zig versions"; # Added 2025-08-09
>    cloudlogoffline = throw "cloudlogoffline has been removed"; # Added 2025-05-18
>    cockroachdb-bin = throw "'cockroachdb-bin' has been renamed to/replaced by 'cockroachdb'"; # Converted to throw 2025-10-27
>    code-browser-gtk2 = throw "'code-browser-gtk2' has been removed, as it was broken since 22.11"; # Added 2025-08-22
>    code-browser-gtk = throw "'code-browser-gtk' has been removed, as it was broken since 22.11"; # Added 2025-08-22
>    code-browser-qt = throw "'code-browser-qt' has been removed, as it was broken since 22.11"; # Added 2025-08-22
> +  codemov = throw "'codemov' has been removed, as it has been unmaintained since august 2023"; # Added 2026-01-01
> +  codevis = throw "'codevis' has been removed, as it has been unmaintained since february 2024"; # Added 2026-01-01

Probably too near? Found 2 consumers
