From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whichllm: init at 0.5.7
Date: Sun, 31 May 2026 18:28:38 +0000
Message-ID: <522384.rc3330722911@nixpkgs.nixlore.dev>
In-Reply-To: <522384.patch.68be53ef08b8@nixpkgs.nixlore.dev>
References: <522384@nixpkgs.nixlore.dev> <522384.patch.68be53ef08b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522384#discussion_r3330722911
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whichllm/package.nix b/pkgs/by-name/wh/whichllm/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  disabledTests = [
> +    # require network access
> +    "test_plan_no_model_found_shows_error"
> +    "test_snippet_no_model_found"
> +  ];
> +
> +  pythonImportsCheck = [ "whichllm" ];

A `versionCheckHook` would be nice if it is possible.
