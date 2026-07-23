From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog-pup: init at 1.7.0
Date: Thu, 23 Jul 2026 20:04:35 +0000
Message-ID: <544884.rc3641030952@nixpkgs.nixlore.dev>
In-Reply-To: <544884.rc3641003643@nixpkgs.nixlore.dev>
References: <544884@nixpkgs.nixlore.dev> <544884.rc3641003643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544884#discussion_r3641030952
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/datadog-pup/package.nix b/pkgs/by-name/da/datadog-pup/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-zXb6SM6ylFVoIg+M7loNvPT45mda1okTSXslfLzOHpQ=";
> +  };
> +
> +  cargoHash = "sha256-b3aDH3UOa7VSiLEGZkr8EIvsZ9WnADnHOL8EOnAKHkM=";
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  doCheck = false;

There were some issues with them causing problems when running in parallel and there were others that were failing. I can look into enabling this again and adding the exceptions to make it work.
