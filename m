From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] EDHM-UI: init at 3.0.46
Date: Mon, 08 Sep 2025 20:37:12 +0000
Message-ID: <440557.rc2331322411@nixpkgs.nixlore.dev>
In-Reply-To: <440557.patch.4dba58270443@nixpkgs.nixlore.dev>
References: <440557@nixpkgs.nixlore.dev> <440557.patch.4dba58270443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440557#discussion_r2331322411
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edhm-ui/package.nix b/pkgs/by-name/ed/edhm-ui/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +    url = "https://github.com/BlueMystical/EDHM_UI/releases/download/v${version}/edhm-ui-v3-linux-x64.zip";
> +    sha256 = "0yq0q8cb5gkyp76738n1k7dl4zhvzdqvglap4qavf1s97zkpinya";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    unzip
> +    makeWrapper

```suggestion
    makeBinaryWrapper
```
