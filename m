From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rns-page-node: init at 1.1.0
Date: Sun, 24 Aug 2025 02:19:21 +0000
Message-ID: <430984.rc2296441828@nixpkgs.nixlore.dev>
In-Reply-To: <430984.patch.bcdcc3a8427e@nixpkgs.nixlore.dev>
References: <430984@nixpkgs.nixlore.dev> <430984.patch.bcdcc3a8427e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430984#discussion_r2296441828
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rn/rns-page-node/package.nix b/pkgs/by-name/rn/rns-page-node/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "rns-page-node";
> +  version = "1.0.0";
> +
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Sudo-Ivan";
> +    repo = pname;

```suggestion
    repo = "rns-page-node";
```
