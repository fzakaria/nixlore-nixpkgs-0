From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ov-cli: init at 0.5.3
Date: Thu, 19 Nov 2026 05:42:37 +0000
Message-ID: <584587.rc4624795460@nixpkgs.nixlore.dev>
In-Reply-To: <584587.rc4537702395@nixpkgs.nixlore.dev>
References: <584587@nixpkgs.nixlore.dev> <584587.rc4537702395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584587#discussion_r4624795460
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/ov-cli/package.nix b/pkgs/by-name/ov/ov-cli/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "^v([0-9.]+)$"
> +    ];

You're right, fixed.
