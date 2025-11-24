From: "mipmip" <mipmip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/documenso: init module
Date: Mon, 24 Nov 2025 10:18:54 +0000
Message-ID: <458221.rc2555613719@nixpkgs.nixlore.dev>
In-Reply-To: <458221.rc2553763562@nixpkgs.nixlore.dev>
References: <458221@nixpkgs.nixlore.dev> <458221.rc2553763562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458221#discussion_r2555613719
X-GitHub-Login: mipmip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/documenso.md b/nixos/modules/services/web-apps/documenso.md
> @@ -0,0 +1,41 @@
> [...]
> +```
> +
> +If you want to create some initial database content including an admin user run
> +the following command:
> +
> +```ShellSession
> +systemctl start documenso-seed-database
> +```

good point. I'll investigate this.
