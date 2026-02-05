From: "helsinki-Jo" <helsinki-Jo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: 1.29.4 -> 1.29.5, 1.28.0 -> 1.28.2
Date: Thu, 05 Feb 2026 11:21:35 +0000
Message-ID: <487198.rc2768538397@nixpkgs.nixlore.dev>
In-Reply-To: <487198.patch.a71a5c9f293f@nixpkgs.nixlore.dev>
References: <487198@nixpkgs.nixlore.dev> <487198.patch.a71a5c9f293f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487198#discussion_r2768538397
X-GitHub-Login: helsinki-Jo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/stable.nix b/pkgs/servers/http/nginx/stable.nix
> @@ -1,13 +1,6 @@
> [...]
> -  hash = "sha256-xrXGsIbA3508o/9eCEwdDvkJ5gOCecccHD6YX1dv92o=";
> -  extraPatches = [
> -    (fetchpatch {
> -      name = "CVE-2025-53859.patch";
> -      url = "https://nginx.org/download/patch.2025.smtp.txt";
> -      hash = "sha256-v49sLskFNMoKuG8HQISw8ST7ga6DS+ngJiL0D3sUyGk=";
> -    })
> -  ];

Just a sanity check from my side, that patch is included through [Mail: improved error handling in plain/login/cram-md5 auth methods.](https://github.com/nginx/nginx/commit/fbbbf189dadf3bd59c2462af68c16f2c2874d4ee.patch) in 1.28.2.
