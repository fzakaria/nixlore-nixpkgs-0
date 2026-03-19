From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ytsub: init at 0.9.0
Date: Thu, 19 Mar 2026 10:55:49 +0000
Message-ID: <501188.rc2959254508@nixpkgs.nixlore.dev>
In-Reply-To: <501188.patch.6c3a60c1da57@nixpkgs.nixlore.dev>
References: <501188@nixpkgs.nixlore.dev> <501188.patch.6c3a60c1da57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501188#discussion_r2959254508
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytsub/package.nix b/pkgs/by-name/yt/ytsub/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-IIp3r5WUTf6neQYoFZFiMo/b5Z8gNg3DeR5uGEo/3mc=";
> +
> +  buildInputs = [ sqlite ];
> +
> +  meta = {
> +    description = "A subscriptions only TUI Youtube client";

```suggestion
    description = "Subscriptions only TUI Youtube client";
```
