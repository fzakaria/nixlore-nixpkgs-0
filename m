From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Tue, 10 Mar 2026 10:22:08 +0000
Message-ID: <496253.rc2910748969@nixpkgs.nixlore.dev>
In-Reply-To: <496253.rc2910182123@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev> <496253.rc2910182123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#discussion_r2910748969
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix-unwrapped/package.nix b/pkgs/by-name/he/helix-unwrapped/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +      hash = "sha256-RFSzGAcB0mMg/02ykYfTWXzQjLFu2CJ4BkS5HZ/6pBo=";
> +    };
> +
> +    cargoHash = "sha256-Mf0nrgMk1MlZkSyUN6mlM5lmTcrOHn3xBNzmVGtApEU=";
> +
> +    patches = [
> +      # Support mdbook 0.5.x: escape HTML tags in command descriptions
> +      ./mdbook-0.5-support.patch

**I believe** (haven't tested) that [this PR](https://github.com/helix-editor/helix/pull/15357) should allow us to remove this patch.
