From: "wathiede" <wathiede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camset: patch to work with numpy >=2.3
Date: Sun, 24 May 2026 18:24:12 +0000
Message-ID: <484806.rc3295111837@nixpkgs.nixlore.dev>
In-Reply-To: <484806.rc3295006279@nixpkgs.nixlore.dev>
References: <484806@nixpkgs.nixlore.dev> <484806.rc3295006279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484806#discussion_r3295111837
X-GitHub-Login: wathiede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/camset/package.nix b/pkgs/by-name/ca/camset/package.nix
> @@ -20,6 +21,14 @@ python3Packages.buildPythonApplication {
>      rev = "b813ba9b1d29f2d46fad268df67bf3615a324f3e";
>      hash = "sha256-vTF3MJQi9fZZDlbEj5800H22GGWOte3+KZCpSnsSTaQ=";
>    };
> +  patches = [
> +    # remove when https://github.com/azeam/camset/pull/30 merged
> +    (fetchpatch {
> +      url = "https://github.com/azeam/camset/commit/61e500c661cc6f2d5095a380be719c10c0f77c61.patch";

Done
