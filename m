From: "vale981" <vale981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grasp-backend: init at 1.0.1
Date: Fri, 30 Jan 2026 15:13:48 +0000
Message-ID: <483745.rc2746749315@nixpkgs.nixlore.dev>
In-Reply-To: <483745.rc2737170087@nixpkgs.nixlore.dev>
References: <483745@nixpkgs.nixlore.dev> <483745.rc2737170087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483745#discussion_r2746749315
X-GitHub-Login: vale981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grasp-backend/package.nix b/pkgs/by-name/gr/grasp-backend/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hatch-vcs
> +  ];
> +
> +  meta = {
> +    description = "Backend for grasp browser extension";
> +    mainProgram = "grasp_backend";
> +    homepage = "https://github.com/karlicoss/grasp/";
> +    license = lib.licenses.mit;

sorry, i forgot that :P
