From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcad: init at 0.5.0
Date: Sat, 14 Mar 2026 22:04:46 +0000
Message-ID: <491431.rc2935889072@nixpkgs.nixlore.dev>
In-Reply-To: <491431.rc2935567716@nixpkgs.nixlore.dev>
References: <491431@nixpkgs.nixlore.dev> <491431.rc2935567716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491431#discussion_r2935889072
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microcad/package.nix b/pkgs/by-name/mi/microcad/package.nix
> @@ -0,0 +1,223 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Modern programming language for CAD";
> +    homepage = "https://microcad.xyz/";
> +    downloadPage = "https://codeberg.org/microcad/microcad.git";

done
