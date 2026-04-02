From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tusd: init module
Date: Thu, 02 Apr 2026 02:39:41 +0000
Message-ID: <505412.rc3025579364@nixpkgs.nixlore.dev>
In-Reply-To: <505412.patch.52b16dc40d15@nixpkgs.nixlore.dev>
References: <505412@nixpkgs.nixlore.dev> <505412.patch.52b16dc40d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505412#discussion_r3025579364
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/tusd.nix b/nixos/modules/services/web-servers/tusd.nix
> @@ -0,0 +1,156 @@
> [...]
> +      type = types.str;
> +      default = "/files/";
> +      description = "Base path for the HTTP endpoint.";
> +    };
> +
> +    uploadDir = mkOption {
> +      type = types.str;
> +      default = "/var/lib/tusd/data";

```suggestion
      type = types.path;
      default = /var/lib/tusd/data;
```
