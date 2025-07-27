From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] merchant: init at 1.0.5
Date: Sun, 27 Jul 2025 02:52:14 +0000
Message-ID: <428749.rc2233611253@nixpkgs.nixlore.dev>
In-Reply-To: <428749.patch.b2176d402452@nixpkgs.nixlore.dev>
References: <428749@nixpkgs.nixlore.dev> <428749.patch.b2176d402452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428749#discussion_r2233611253
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/merchant/package.nix b/pkgs/by-name/me/merchant/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-OlpOFjRQ1ifi8/dwuTbtRbjzI3v6egEuW3iB2zQN9LU=";
> +  };
> +
> +  cargoHash = "sha256-J55RDe92XsR1gJf0cM6EmL4BfMotyHwesP7UMac7uM0=";
> +
> +  meta = {
> +    description = "A clone of the classic terminal UI game Drug Wars";

```suggestion
    description = "Clone of the classic terminal UI game Drug Wars";
```
