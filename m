From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comet-gog: add comet-gog_heroic variant
Date: Sat, 29 Nov 2025 16:14:24 +0000
Message-ID: <466302.rc2573080456@nixpkgs.nixlore.dev>
In-Reply-To: <466302.patch.3451b2ce4a00@nixpkgs.nixlore.dev>
References: <466302@nixpkgs.nixlore.dev> <466302.patch.3451b2ce4a00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466302#discussion_r2573080456
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comet-gog_heroic/package.nix b/pkgs/by-name/co/comet-gog_heroic/package.nix
> @@ -0,0 +1,7 @@
> +{
> +  comet-gog,
> +}:
> +
> +comet-gog.override {
> +  comet-gog_kind = "heroic";
> +}

Missing trailing newline at end of file. By convention, Nix files in nixpkgs should end with a newline character. This is consistent with other similar override-based packages in `pkgs/by-name` (e.g., `cocoapods-beta/package.nix`, `armagetronad-dedicated/package.nix`, etc.).
```suggestion
}
```
