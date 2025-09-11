From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsertrix-crawler: init at 1.12.4
Date: Thu, 11 Sep 2025 04:56:26 +0000
Message-ID: <441904.rc2338562357@nixpkgs.nixlore.dev>
In-Reply-To: <441904.patch.d6fa94697cca@nixpkgs.nixlore.dev>
References: <441904@nixpkgs.nixlore.dev> <441904.patch.d6fa94697cca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441904#discussion_r2338562357
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/browsertrix-crawler/package.nix b/pkgs/by-name/br/browsertrix-crawler/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +in stdenv.mkDerivation (finalAttrs: {
> +  pname = "browsertrix-crawler";
> +  inherit version;
> +  src = fetchFromGitHub {
> +    owner = "webrecorder";
> +    repo = "browsertrix-crawler";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
