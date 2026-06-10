From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inngest: init at 1.34.0
Date: Wed, 10 Jun 2026 01:06:18 +0000
Message-ID: <513849.rc3384808129@nixpkgs.nixlore.dev>
In-Reply-To: <513849.patch.3eef782bfb4a@nixpkgs.nixlore.dev>
References: <513849@nixpkgs.nixlore.dev> <513849.patch.3eef782bfb4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513849#discussion_r3384808129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    homepage = "https://github.com/inngest/inngest";
> +    changelog = "https://github.com/inngest/inngest/releases/tag/v${version}";
> +    license = lib.licenses.sspl;
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];
> +    maintainers = with lib.maintainers; [
> +      darwin67
> +      highjeans
> +      jpwilliams

Please only add yourself here as the others PRs are stale and we do not want to diffuse responsibility
