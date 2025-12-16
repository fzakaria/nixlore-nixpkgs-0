From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kasasa: init at 1.1.4
Date: Tue, 16 Dec 2025 07:43:58 +0000
Message-ID: <471016.rc2622162288@nixpkgs.nixlore.dev>
In-Reply-To: <471016.patch.358e55dca109@nixpkgs.nixlore.dev>
References: <471016@nixpkgs.nixlore.dev> <471016.patch.358e55dca109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471016#discussion_r2622162288
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kasasa/package.nix b/pkgs/by-name/ka/kasasa/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "kasasa";
> +  version = "1.1.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "KelvinNovais";
> +    repo = "Kasasa";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
