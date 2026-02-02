From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-blocklist-import: init at 3.7.1
Date: Mon, 02 Feb 2026 13:19:12 +0000
Message-ID: <486054.rc2754297362@nixpkgs.nixlore.dev>
In-Reply-To: <486054.patch.a5e0eedf0cc3@nixpkgs.nixlore.dev>
References: <486054@nixpkgs.nixlore.dev> <486054.patch.a5e0eedf0cc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486054#discussion_r2754297362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowdsec-blocklist-import/package.nix b/pkgs/by-name/cr/crowdsec-blocklist-import/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "crowdsec-blocklist-import";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "wolffcatskyy";
> +    repo = "crowdsec-blocklist-import";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
