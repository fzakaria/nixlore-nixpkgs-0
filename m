From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ergohaven-entropy: init at 0.3.1
Date: Mon, 27 Jul 2026 03:59:36 +0000
Message-ID: <531390.rc3654306616@nixpkgs.nixlore.dev>
In-Reply-To: <531390.patch.023cd6adce56@nixpkgs.nixlore.dev>
References: <531390@nixpkgs.nixlore.dev> <531390.patch.023cd6adce56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531390#discussion_r3654306616
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/ergohaven-entropy/package.nix b/pkgs/by-name/er/ergohaven-entropy/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "ergohaven-entropy";
> +  version = "0.2.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "ergohaven";
> +    repo = "entropy";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
