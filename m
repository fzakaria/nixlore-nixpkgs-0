From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {whichllm,dgpu}: nixpkgs compliance fixes
Date: Thu, 04 Jun 2026 15:26:46 +0000
Message-ID: <527806.rc3357099589@nixpkgs.nixlore.dev>
In-Reply-To: <527806.rc3356933619@nixpkgs.nixlore.dev>
References: <527806@nixpkgs.nixlore.dev> <527806.rc3356933619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527806#discussion_r3357099589
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whichllm/package.nix b/pkgs/by-name/wh/whichllm/package.nix
> @@ -44,8 +45,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
>  
>    pythonImportsCheck = [ "whichllm" ];
>  
> +  passthru.updateScript = nix-update-script { };

Removed update scripts for python packages
