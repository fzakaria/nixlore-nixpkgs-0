From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks-server: init at 0.1.5
Date: Mon, 21 Jul 2025 03:17:20 +0000
Message-ID: <426432.rc2218112688@nixpkgs.nixlore.dev>
In-Reply-To: <426432.patch.4dc5df464b87@nixpkgs.nixlore.dev>
References: <426432@nixpkgs.nixlore.dev> <426432.patch.4dc5df464b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426432#discussion_r2218112688
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foks-server/package.nix b/pkgs/by-name/fo/foks-server/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://foks.pub";
> +    description = "Federated key management and distribution system server.";
> +    mainProgram = "foks-server";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ poptart ];
> +  };

```suggestion
  meta = {
    description = "Federated key management and distribution system";
    homepage = "https://foks.pub";
    downloadPage = "https://github.com/foks-proj/go-foks";
    changelog = "https://github.com/foks-proj/go-foks/releases/tag/${src.tag}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ poptart ];
    mainProgram = "foks-server";
  };
```
