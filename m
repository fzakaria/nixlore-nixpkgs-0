From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbb-tui: init at 1.13.4
Date: Wed, 22 Apr 2026 07:01:41 +0000
Message-ID: <511553.rc3122122639@nixpkgs.nixlore.dev>
In-Reply-To: <511553.patch.b2e3d337fa70@nixpkgs.nixlore.dev>
References: <511553@nixpkgs.nixlore.dev> <511553.patch.b2e3d337fa70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511553#discussion_r3122122639
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbb-tui/package.nix b/pkgs/by-name/sb/sbb-tui/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "sbb-tui";
> +  version = "1.13.4";
> +  __structuredAttrs = true;
> +  src = fetchFromGitHub {
> +    owner = "Necrom4";
> +    repo = "sbb-tui";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-JLjAhs5UbqgNYqpA3cDucrAS6ell+0JiDJNf7G33Nhs=";

```suggestion
    hash = "sha256-JLjAhs5UbqgNYqpA3cDucrAS6ell+0JiDJNf7G33Nhs=";
```
