From: "wduo87391" <wduo87391@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] project-graph: init at 3.0.7
Date: Wed, 27 May 2026 12:45:54 +0000
Message-ID: <524799.rc3310836141@nixpkgs.nixlore.dev>
In-Reply-To: <524799.rc3310481291@nixpkgs.nixlore.dev>
References: <524799@nixpkgs.nixlore.dev> <524799.rc3310481291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524799#discussion_r3310836141
X-GitHub-Login: wduo87391
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/project-graph/package.nix b/pkgs/by-name/pr/project-graph/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  meta = {
> +    description = "Node-based visual tool for organizing thoughts and notes"; # 确保首字母大写且无句号
> +    homepage = "https://graphif.dev/";
> +    license = with lib.licenses; [
> +      mit
> +      gpl3Plus
> +    ];

 Here is, https://github.com/graphif/project-graph/tree/master/app
