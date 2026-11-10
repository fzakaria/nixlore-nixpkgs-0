From: "GeoffreyFrogeye" <GeoffreyFrogeye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.2.1
Date: Tue, 10 Nov 2026 19:55:26 +0000
Message-ID: <481455.rc4529792860@nixpkgs.nixlore.dev>
In-Reply-To: <481455.rc4491681875@nixpkgs.nixlore.dev>
References: <481455@nixpkgs.nixlore.dev> <481455.rc4491681875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481455#discussion_r4529792860
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    extraArgs = [
> +      "--version-regex"
> +      "v(.+)"
> +    ];
> +  };
> +
> +  meta = {
> +    description = "CalDAV task manager for power users";

Done.
