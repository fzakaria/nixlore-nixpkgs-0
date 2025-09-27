From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluemoon: init at 2.13
Date: Sat, 27 Sep 2025 15:29:35 +0000
Message-ID: <446658.rc2384214862@nixpkgs.nixlore.dev>
In-Reply-To: <446658.patch.68acf43ca24f@nixpkgs.nixlore.dev>
References: <446658@nixpkgs.nixlore.dev> <446658.patch.68acf43ca24f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446658#discussion_r2384214862
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluemoon/package.nix b/pkgs/by-name/bl/bluemoon/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "bluemoon";
> +  version = "2.13";
> +
> +  src = fetchFromGitLab {
> +    owner = "esr";
> +    repo = "bluemoon";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
