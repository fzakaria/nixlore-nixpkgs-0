From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-service: init at 0.1.21
Date: Sat, 25 Jul 2026 18:39:49 +0000
Message-ID: <545675.rc3650794794@nixpkgs.nixlore.dev>
In-Reply-To: <545675.patch.7c51ba2a3ee2@nixpkgs.nixlore.dev>
References: <545675@nixpkgs.nixlore.dev> <545675.patch.7c51ba2a3ee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545675#discussion_r3650794794
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stremio-service/package.nix b/pkgs/by-name/st/stremio-service/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +    inherit server;
> +  };
> +
> +  meta = {
> +    mainProgram = "stremio-service";
> +    description = "Modern media center that gives you the freedom to watch everything you want (Service only)";
> +    homepage = "https://www.stremio.com/";
> +    license = with lib.licenses; [

we could maybe use [compound licenses](https://github.com/NixOS/nixpkgs/pull/468378/changes#diff-9c1b3fea9dfcb1a6c1154253a234e794b1c2e49c4c84421bac388786ad0615de) here to clarify their relation as structured data
