From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eumdac: init at 3.1.1
Date: Sat, 28 Feb 2026 20:55:28 +0000
Message-ID: <494792.rc2867880426@nixpkgs.nixlore.dev>
In-Reply-To: <494792.patch.350041ca744e@nixpkgs.nixlore.dev>
References: <494792@nixpkgs.nixlore.dev> <494792.patch.350041ca744e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494792#discussion_r2867880426
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eumdac/default.nix b/pkgs/development/python-modules/eumdac/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    responses
> +  ];
> +
> +  preCheck = ''
> +    export HOME="$TMPDIR"

```suggestion
```
