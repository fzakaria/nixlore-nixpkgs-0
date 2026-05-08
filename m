From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapv: 0.2.1.2 -> 0.2.1.3
Date: Fri, 08 May 2026 19:17:56 +0000
Message-ID: <514552.rc3210825685@nixpkgs.nixlore.dev>
In-Reply-To: <514552.rc3210781369@nixpkgs.nixlore.dev>
References: <514552@nixpkgs.nixlore.dev> <514552.rc3210781369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514552#discussion_r3210825685
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openapv/package.nix b/pkgs/by-name/op/openapv/package.nix
> @@ -12,13 +12,13 @@ let
> [...]
>    pname = "openapv";
> -  version = "0.2.1.2";
> +  version = "0.2.1.3-fix";
>  
>    src = fetchFromGitHub {
>      owner = "AcademySoftwareFoundation";
>      repo = "openapv";
>      tag = "v${finalAttrs.version}";

I'm personally not sure which one is better since there is a clear distinction between the `v0.2.1.3` and `v0.2.1.3-fix` tag. Both is fine with me though.
