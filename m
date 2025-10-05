From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Sun, 05 Oct 2025 20:46:55 +0000
Message-ID: <445078.rc2404660801@nixpkgs.nixlore.dev>
In-Reply-To: <445078.rc2378082222@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev> <445078.rc2378082222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#discussion_r2404660801
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vclab-nexus/package.nix b/pkgs/by-name/vc/vclab-nexus/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +      url = "https://github.com/cnr-isti-vclab/nexus/commit/141ba17059f3680a74ce1178ed4245412f76061f.patch";
> +      hash = "sha256-iY84QIpliC1BIImI/6S6E6fQwMKPmmTiwouCXW6wLuM=";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    libsForQt5.wrapQtAppsHook

No :(
https://github.com/cnr-isti-vclab/nexus/blob/master/CMakeLists.txt#L16
