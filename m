From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drift: init at 0.6.1
Date: Mon, 23 Mar 2026 15:00:37 +0000
Message-ID: <501529.rc2975621087@nixpkgs.nixlore.dev>
In-Reply-To: <501529.patch.19332d1728a8@nixpkgs.nixlore.dev>
References: <501529@nixpkgs.nixlore.dev> <501529.patch.19332d1728a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501529#discussion_r2975621087
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drift/package.nix b/pkgs/by-name/dr/drift/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "phlx0";
> +    repo = "drift";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-jI6SFbOOp6iS0ERejcQE3YQNDTWTWpsMUCrJr/vKgRw=";
> +  };
> +
> +  vendorHash = "sha256-0Rn42VLNV+4HFJomMfiCp8g4tdq+5yE/KMIUSpan8t8=";

```suggestion
  vendorHash = "sha256-FsNa9qp2MnPk1onv/O13mFi+82yP7D4LdILZsNzHs+4=";
```
Same for here. Verify them if you want.
