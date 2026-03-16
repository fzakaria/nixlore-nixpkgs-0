From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feedo: init at 1.1.31
Date: Mon, 16 Mar 2026 23:30:24 +0000
Message-ID: <498901.rc2943551891@nixpkgs.nixlore.dev>
In-Reply-To: <498901.patch.cf48a0997316@nixpkgs.nixlore.dev>
References: <498901@nixpkgs.nixlore.dev> <498901.patch.cf48a0997316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498901#discussion_r2943551891
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feedo/package.nix b/pkgs/by-name/fe/feedo/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    hash = "sha256-GMXCvKJcz4uowsphCaSTPdp1ijBlP2Oxpqlph7VX6hw=";
> +  };
> +
> +  cargoHash = "sha256-SdN6R7TAdG086VsBSQRnxkgjYrTyQ1oT0zPgEmElAJc=";
> +
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';

```suggestion
  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
```
