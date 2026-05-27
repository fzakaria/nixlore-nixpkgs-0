From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] project-graph: init at 3.0.7
Date: Wed, 27 May 2026 11:18:01 +0000
Message-ID: <524799.rc3310469885@nixpkgs.nixlore.dev>
In-Reply-To: <524799.patch.2391734f4f4c@nixpkgs.nixlore.dev>
References: <524799@nixpkgs.nixlore.dev> <524799.patch.2391734f4f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524799#discussion_r3310469885
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/project-graph/package.nix b/pkgs/by-name/pr/project-graph/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    description = "Node-based visual tool for organizing thoughts and notes"; # 确保首字母大写且无句号
> +    homepage = "https://graphif.dev/";
> +    license = with lib.licenses; [
> +      mit
> +      gpl3Plus
> +    ];
> +    mainProgram = "project-graph";
> +    maintainers = [ ];

Nixpkgs already has too much orphan packages. Adding another one will just grow the problem. Either add yourself as the maintainer (if you are willing to keep maintaining it) or find someone.
