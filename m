From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perf: clean up, fix compliance issue
Date: Mon, 01 Sep 2025 15:23:59 +0000
Message-ID: <439229.rc2314224992@nixpkgs.nixlore.dev>
In-Reply-To: <439229.patch.a972ce86be5b@nixpkgs.nixlore.dev>
References: <439229@nixpkgs.nixlore.dev> <439229.patch.a972ce86be5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439229#discussion_r2314224992
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perf/package.nix b/pkgs/by-name/pe/perf/package.nix
> @@ -206,6 +174,5 @@ stdenv.mkDerivation {
>      mainProgram = "perf";
>      maintainers = with maintainers; [ tobim ];
>      platforms = platforms.linux;

Could set non-redistributable when withLibbfd is enabled?
