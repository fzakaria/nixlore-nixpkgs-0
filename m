From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glci: init at 0.7.0
Date: Sun, 09 Aug 2026 16:18:49 +0000
Message-ID: <550828.rc3744429449@nixpkgs.nixlore.dev>
In-Reply-To: <550828.patch.9ab30317f45a@nixpkgs.nixlore.dev>
References: <550828@nixpkgs.nixlore.dev> <550828.patch.9ab30317f45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550828#discussion_r3744429449
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glci/package.nix b/pkgs/by-name/gl/glci/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitLab {
> +    group = "gitlab-org/ci-cd";
> +    owner = "runner-tools";
> +    repo = "glci";
> +    rev = "917cd8ecaf1af7377d48ee83cdd1b2c35c6c53c2";

Use `finalAttrs.version`
