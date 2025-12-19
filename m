From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arjun: 2.2.7 -> 2.2.7-unstable-2025-02-20
Date: Fri, 19 Dec 2025 21:17:21 +0000
Message-ID: <460451.rc2636328610@nixpkgs.nixlore.dev>
In-Reply-To: <460451.rc2513720677@nixpkgs.nixlore.dev>
References: <460451@nixpkgs.nixlore.dev> <460451.rc2513720677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460451#discussion_r2636328610
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arjun/package.nix b/pkgs/by-name/ar/arjun/package.nix
> @@ -32,7 +32,7 @@ python3.pkgs.buildPythonApplication rec {
>    meta = {
>      description = "HTTP parameter discovery suite";
>      homepage = "https://github.com/s0md3v/Arjun";
> -    changelog = "https://github.com/s0md3v/Arjun/blob/${version}/CHANGELOG.md";
> +    changelog = "https://github.com/s0md3v/Arjun/blob/2.2.7/CHANGELOG.md";

whoops, somehow when doing this I thought changelog was pointing to a github release page, so rev wouldn't work.
