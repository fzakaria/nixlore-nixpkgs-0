From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.docker.docker: init at 0.17.0
Date: Sun, 12 Oct 2025 02:17:45 +0000
Message-ID: <447852.rc2423284493@nixpkgs.nixlore.dev>
In-Reply-To: <447852.patch.278b84e1e5f9@nixpkgs.nixlore.dev>
References: <447852@nixpkgs.nixlore.dev> <447852.patch.278b84e1e5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447852#discussion_r2423284493
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/docker.docker/default.nix b/pkgs/applications/editors/vscode/extensions/docker.docker/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  mktplcRef = base // {
> +    publisher = "docker";
> +    name = "docker";
> +    version = "0.17.0";
> +  };
> +
> +  meta = {
> +    description = "Official Docker DX (Developer Experience) extension. Edit smarter, ship faster with an enhanced Docker-development experience.";

Not end with a period.
Be short, just one sentence.
Avoid subjective language.
https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
