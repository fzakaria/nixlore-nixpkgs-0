From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Sun, 14 Sep 2025 19:07:27 +0000
Message-ID: <440513.rc2347515690@nixpkgs.nixlore.dev>
In-Reply-To: <440513.patch.28a4aacb93a4@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev> <440513.patch.28a4aacb93a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#discussion_r2347515690
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otterwiki/package.nix b/pkgs/by-name/ot/otterwiki/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    wsgiModule = "otterwiki.server:app";
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "A minimalistic wiki powered by python, markdown and git";
> +    homepage = "https://otterwiki.com/";
> +    changelog = "https://github.com/redimp/otterwiki/blob/main/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/redimp/otterwiki/blob/${src.tag}/CHANGELOG.md";
```
