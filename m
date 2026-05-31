From: "GirardR1006" <GirardR1006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariannefont: init at 0-unstable-2021-12-05
Date: Sun, 31 May 2026 10:31:32 +0000
Message-ID: <526013.rc3330058659@nixpkgs.nixlore.dev>
In-Reply-To: <526013.rc3329082473@nixpkgs.nixlore.dev>
References: <526013@nixpkgs.nixlore.dev> <526013.rc3329082473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526013#discussion_r3330058659
X-GitHub-Login: GirardR1006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mariannefont/package.nix b/pkgs/by-name/ma/mariannefont/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "mariannefont";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "JohannCOSTE";
> +    repo = "marianne_ttf_tcpdf";
> +    rev = "ee4d5025cd37b03562a0f2fb333b081fe7196dc5";
> +    leaveDotGit = true;

Indeed no, I thought it was necessary for getting the repo instead of the source, but I was mistaken.
