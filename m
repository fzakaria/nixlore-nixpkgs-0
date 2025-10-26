From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-meta: 0.5.3 -> 25.12
Date: Sun, 26 Oct 2025 21:17:39 +0000
Message-ID: <452614.rc2464114966@nixpkgs.nixlore.dev>
In-Reply-To: <452614.patch.353d6e43424a@nixpkgs.nixlore.dev>
References: <452614@nixpkgs.nixlore.dev> <452614.patch.353d6e43424a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452614#discussion_r2464114966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-meta/package.nix b/pkgs/by-name/ma/mautrix-meta/package.nix
> @@ -15,21 +15,29 @@
> [...]
> -  vendorHash = "sha256-xibBQNwXzpbvS9nVBBRyJK95I5EqF1Xde1TL1BEZmnA=";
> +  vendorHash = "sha256-NwnNFruc5Z162PkbShcgJkrQfcxHIF6UrP8vLbJkicI=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X"
> +    "main.Tag=${tag}"

```suggestion
    "main.Tag=${src.tag}"
```
