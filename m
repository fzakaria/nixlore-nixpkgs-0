From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raccoin: init at 0.2.0
Date: Thu, 28 Aug 2025 16:13:53 +0000
Message-ID: <437949.rc2307902591@nixpkgs.nixlore.dev>
In-Reply-To: <437949.patch.aa3f01e9bb47@nixpkgs.nixlore.dev>
References: <437949@nixpkgs.nixlore.dev> <437949.patch.aa3f01e9bb47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437949#discussion_r2307902591
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raccoin/package.nix b/pkgs/by-name/ra/raccoin/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  meta = with lib; {
> +    description =
> +      "Crypto portfolio & capital-gains reporting tool (Rust + Slint)";
> +    #longDescription = ''
> +    #
> +    #'';
> +    homepage = "https://raccoin.org";
> +    changelog = "https://github.com/bjorn/raccoin/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/bjorn/raccoin/releases/tag/v${finalAttrs.version}";
```
