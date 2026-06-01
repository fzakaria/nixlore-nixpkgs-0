From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whichllm: init at 0.5.7
Date: Mon, 01 Jun 2026 07:20:49 +0000
Message-ID: <522384.rc3332290696@nixpkgs.nixlore.dev>
In-Reply-To: <522384.rc3330722911@nixpkgs.nixlore.dev>
References: <522384@nixpkgs.nixlore.dev> <522384.rc3330722911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522384#discussion_r3332290696
X-GitHub-Login: jaredmontoya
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

Done
