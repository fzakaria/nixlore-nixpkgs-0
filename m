From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uniqtoo: init at 0.3.0
Date: Mon, 15 Dec 2025 22:46:15 +0000
Message-ID: <460431.rc2621104945@nixpkgs.nixlore.dev>
In-Reply-To: <460431.patch.fba4c094c30c@nixpkgs.nixlore.dev>
References: <460431@nixpkgs.nixlore.dev> <460431.patch.fba4c094c30c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460431#discussion_r2621104945
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/uniqtoo/package.nix b/pkgs/by-name/un/uniqtoo/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-PwEplSiFw+MNY61V2q9EhyYARQuaHvZ74Iv41dTVWIY=";
> +
> +  meta = {
> +    description = "A version of `sort | uniq -c` with output that updates in real-time as each line is parsed";
> +    homepage = "https://github.com/JakeWharton/uniqtoo/";
> +    license = lib.licenses.asl20;

```suggestion
    license = lib.licenses.asl20;
    platforms = lib.platforms.unix;
```
