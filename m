From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beads: init at 0.27.2
Date: Thu, 27 Nov 2025 01:55:33 +0000
Message-ID: <464143.rc2566943214@nixpkgs.nixlore.dev>
In-Reply-To: <464143.patch.847f180a9d23@nixpkgs.nixlore.dev>
References: <464143@nixpkgs.nixlore.dev> <464143.patch.847f180a9d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464143#discussion_r2566943214
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beads/package.nix b/pkgs/by-name/be/beads/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "beads";
> +  version = "0.24.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "steveyegge";
> +    repo = "beads";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
