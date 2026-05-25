From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oshu: init at 2.0.3
Date: Mon, 25 May 2026 18:31:54 +0000
Message-ID: <523713.rc3299515503@nixpkgs.nixlore.dev>
In-Reply-To: <523713.patch.37e17c1e2986@nixpkgs.nixlore.dev>
References: <523713@nixpkgs.nixlore.dev> <523713.patch.37e17c1e2986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523713#discussion_r3299515503
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oshu/package.nix b/pkgs/by-name/os/oshu/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "oshu";
> +  version = "2.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "fmang";
> +    repo = "oshu";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
