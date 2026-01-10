From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hongdown: init at 0.3.2
Date: Sat, 10 Jan 2026 19:32:59 +0000
Message-ID: <478761.rc2678923163@nixpkgs.nixlore.dev>
In-Reply-To: <478761.patch.d6964203f5af@nixpkgs.nixlore.dev>
References: <478761@nixpkgs.nixlore.dev> <478761.patch.d6964203f5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478761#discussion_r2678923163
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hongdown/package.nix b/pkgs/by-name/ho/hongdown/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "dahlia";
> +    repo = "hongdown";
> +    rev = "${version}";
> +    hash = "sha256-dXDzzXNy5noOVCTmzueospo9xJdwdDswAWpkkFBOeLQ=";
> +  };
> +  cargoHash = "sha256-lV+lPM/AAnhvoekR5iEWbes9aShqTbkDCJSw56eqUgI=";
> +  meta = {
> +    description = "A Markdown formatter that enforces Hong Minhee's Markdown style conventions";

```suggestion
    description = "Markdown formatter that enforces Hong Minhee's Markdown style conventions";
```
