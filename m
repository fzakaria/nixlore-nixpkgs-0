From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glci: init at 0.7.0
Date: Tue, 10 Nov 2026 21:11:04 +0000
Message-ID: <550828.rc4530588525@nixpkgs.nixlore.dev>
In-Reply-To: <550828.patch.9ab30317f45a@nixpkgs.nixlore.dev>
References: <550828@nixpkgs.nixlore.dev> <550828.patch.9ab30317f45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550828#discussion_r4530588525
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glci/package.nix b/pkgs/by-name/gl/glci/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Run GitLab CI/CD pipelines locally";
> +    homepage = "https://gitlab.com/gitlab-org/ci-cd/runner-tools/glci";
> +    changelog = "https://glci-e20136.gitlab.io/changelog/v${finalAttrs.version}/";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ lildojd ];

if you want also feel free to add me to the maintainer list, I'd be happy to help maintain this. :)
