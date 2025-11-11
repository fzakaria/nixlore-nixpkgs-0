From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arjun: 2.2.7 -> 2.2.7-unstable-2025-02-20
Date: Tue, 11 Nov 2025 18:39:09 +0000
Message-ID: <460451.rc2515267510@nixpkgs.nixlore.dev>
In-Reply-To: <460451.rc2513720677@nixpkgs.nixlore.dev>
References: <460451@nixpkgs.nixlore.dev> <460451.rc2513720677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460451#discussion_r2515267510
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

I was thinking the same, but with the version being set to 2.2.7-unstable-2025-02-20, it can't use ${version}. Maybe it's best to just remove the changelog attribute?
