From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volt: init at 1.5.0
Date: Tue, 24 Feb 2026 03:06:16 +0000
Message-ID: <492342.rc2844236379@nixpkgs.nixlore.dev>
In-Reply-To: <492342.patch.5a5f4f36a69e@nixpkgs.nixlore.dev>
References: <492342@nixpkgs.nixlore.dev> <492342.patch.5a5f4f36a69e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492342#discussion_r2844236379
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/volt/package.nix b/pkgs/by-name/vo/volt/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-o/wMeZca7ttTwRSqp5l6XmurDT1oClq7nvfv6WgnSj8=";
> +  };
> +
> +  cargoHash = "sha256-HIae9ZpFsa/XCkoesAaiWaotNloYCz+Km9cICM6r4qE=";
> +
> +  meta = {
> +    description = "An ergonomic terminal settings editor for the Amp coding agent";

```suggestion
    description = "Ergonomic terminal settings editor for the Amp coding agent";
```
