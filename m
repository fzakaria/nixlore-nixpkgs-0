From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playball: init at 3.2.0
Date: Tue, 07 Oct 2025 07:24:35 +0000
Message-ID: <449374.rc2409654045@nixpkgs.nixlore.dev>
In-Reply-To: <449374.patch.1803ac17ae51@nixpkgs.nixlore.dev>
References: <449374@nixpkgs.nixlore.dev> <449374.patch.1803ac17ae51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449374#discussion_r2409654045
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playball/package.nix b/pkgs/by-name/pl/playball/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "playball";
> +  version = "3.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "paaatrick";
> +    repo = "playball";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
