From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glci: init at 0.7.0
Date: Tue, 10 Nov 2026 20:46:01 +0000
Message-ID: <550828.rc4530315464@nixpkgs.nixlore.dev>
In-Reply-To: <550828.patch.9ab30317f45a@nixpkgs.nixlore.dev>
References: <550828@nixpkgs.nixlore.dev> <550828.patch.9ab30317f45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550828#discussion_r4530315464
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glci/package.nix b/pkgs/by-name/gl/glci/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitLab {
> +    group = "gitlab-org/ci-cd";
> +    owner = "runner-tools";
> +    repo = "glci";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
