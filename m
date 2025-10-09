From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-webring: init at 2024-12-18, nixos/go-webring: init module
Date: Thu, 09 Oct 2025 15:57:20 +0000
Message-ID: <448026.rc2417238578@nixpkgs.nixlore.dev>
In-Reply-To: <448026.patch.4ac79e0ba333@nixpkgs.nixlore.dev>
References: <448026@nixpkgs.nixlore.dev> <448026.patch.4ac79e0ba333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448026#discussion_r2417238578
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/go-webring.nix b/nixos/modules/services/web-apps/go-webring.nix
> @@ -0,0 +1,144 @@
> [...]
> +      host = mkOption {
> +        type = types.str;
> +        description = "Host this webring runs on, primarily used for validation";
> +        example = "my-webri.ng";
> +      };
> +
> +      homePageTemplate = mkOption {
> +        type = types.str;

```suggestion
        type = types.path;
```
