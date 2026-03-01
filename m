From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projectdo: init at 1.0.0
Date: Sun, 01 Mar 2026 03:08:41 +0000
Message-ID: <444705.rc2868285288@nixpkgs.nixlore.dev>
In-Reply-To: <444705.patch.beb52b7f7969@nixpkgs.nixlore.dev>
References: <444705@nixpkgs.nixlore.dev> <444705.patch.beb52b7f7969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444705#discussion_r2868285288
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projectdo/package.nix b/pkgs/by-name/pr/projectdo/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "projectdo";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "paldepind";
> +    repo = "projectdo";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
