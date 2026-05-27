From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] project-graph: init at 3.0.7
Date: Wed, 27 May 2026 11:20:20 +0000
Message-ID: <524799.rc3310481291@nixpkgs.nixlore.dev>
In-Reply-To: <524799.patch.2391734f4f4c@nixpkgs.nixlore.dev>
References: <524799@nixpkgs.nixlore.dev> <524799.patch.2391734f4f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524799#discussion_r3310481291
X-GitHub-Login: tomasriveral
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

Where do you find those licenses?
The project is in Chinese (or other language?) and doesn't have a LICENSE file.
