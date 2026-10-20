From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcp-proxy-for-aws: init at v1.8.0
Date: Tue, 20 Oct 2026 09:59:05 +0000
Message-ID: <542430.rc4323732528@nixpkgs.nixlore.dev>
In-Reply-To: <542430.rc3777588003@nixpkgs.nixlore.dev>
References: <542430@nixpkgs.nixlore.dev> <542430.rc3777588003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542430#discussion_r4323732528
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-proxy-for-aws/package.nix b/pkgs/by-name/mc/mcp-proxy-for-aws/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +let
> +  pname = "mcp-proxy-for-aws";
> +  version = "1.6.3";
> +in
> +
> +python3Packages.buildPythonPackage {
> +  __structuredAttrs = true;

No it can not, every package is required to have it...
