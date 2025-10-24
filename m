From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Fri, 24 Oct 2025 04:41:41 +0000
Message-ID: <440052.rc2458864117@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2457075060@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2457075060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2458864117
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/concourse/worker.nix b/nixos/modules/services/continuous-integration/concourse/worker.nix
> @@ -0,0 +1,224 @@
> [...]
> +    workDir = lib.mkOption {
> +      type = lib.types.str;
> +      default = "/var/lib/concourse";
> +      description = "Work directory, which should be backed by sufficient storage.";
> +    };
> +    resourceTypes = lib.mkOption {
> +      type = lib.types.nullOr lib.types.str;
> +      default = null;

If this is set to null, it uses the default resource types.
