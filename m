From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_or-tools:_9.14_=E2=86=92_9.15?=
Date: Tue, 27 Jan 2026 21:06:34 +0000
Message-ID: <484249.rc2733827830@nixpkgs.nixlore.dev>
In-Reply-To: <484249.patch.30f287c28aa5@nixpkgs.nixlore.dev>
References: <484249@nixpkgs.nixlore.dev> <484249.patch.30f287c28aa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484249#discussion_r2733827830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protobuf-matchers/package.nix b/pkgs/by-name/pr/protobuf-matchers/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +  buildInputs = [
> +    gtest
> +    protobuf
> +  ];

meta is missing
