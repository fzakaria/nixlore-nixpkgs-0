From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bulk replace `http://` with `https://`
Date: Wed, 04 Mar 2026 22:42:36 +0000
Message-ID: <496560.rc2886526298@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560#discussion_r2886526298
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/timbreid/default.nix b/pkgs/applications/audio/pd-plugins/timbreid/default.nix
> @@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
>    pname = "timbreid";
>  
>    src = fetchurl {
> -    url = "http://williambrent.conflations.com/pd/timbreID-${finalAttrs.version}-src.zip";
> +    url = "https://williambrent.conflations.com/pd/timbreID-${finalAttrs.version}-src.zip";

https://williambrent.conflations.com/pd/timbreID-0.7.0-src.zip

https://github.com/user-attachments/assets/5f736560-032f-4a3e-a96a-add9ab548ea4
