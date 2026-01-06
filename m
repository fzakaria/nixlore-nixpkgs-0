From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitmal: init at 1.0.2
Date: Tue, 06 Jan 2026 04:08:25 +0000
Message-ID: <477163.rc2663521344@nixpkgs.nixlore.dev>
In-Reply-To: <477163.patch.d43db730215a@nixpkgs.nixlore.dev>
References: <477163@nixpkgs.nixlore.dev> <477163.patch.d43db730215a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477163#discussion_r2663521344
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitmal/package.nix b/pkgs/by-name/gi/gitmal/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  vendorHash = "sha256-12kkN1rh9OWG8YIr9KyHtm1TFJQPUtSpD6ub8zokAhQ=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +

could you add a passthru.updateScript?

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates
