From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clidle: init at 0.1.0
Date: Mon, 13 Oct 2025 01:13:31 +0000
Message-ID: <451465.rc2425070102@nixpkgs.nixlore.dev>
In-Reply-To: <451465.patch.663f7b99f236@nixpkgs.nixlore.dev>
References: <451465@nixpkgs.nixlore.dev> <451465.patch.663f7b99f236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451465#discussion_r2425070102
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clidle/package.nix b/pkgs/by-name/cl/clidle/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = name;
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-WplqB0IvVI/Dyg36xsazhYRpkQxxf+nQo1ye+ewuAiI=";
> +  };
> +  vendorHash = "sha256-vevil9MxPr3YcB7m1Jzvypioq6aOkWrQeFCC1fPeQKw=";
> +
> +  meta = {
> +    changelog = "${url}/releases/tag/${finalAttrs.src.tag}";

```suggestion
    changelog = "${url}/releases/tag/v${finalAttrs.version}";
```
