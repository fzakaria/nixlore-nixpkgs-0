From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rpki-client: init at 9.6
Date: Sun, 28 Sep 2025 20:36:55 +0000
Message-ID: <446920.rc2386325627@nixpkgs.nixlore.dev>
In-Reply-To: <446920.patch.9d92fd53206c@nixpkgs.nixlore.dev>
References: <446920@nixpkgs.nixlore.dev> <446920.patch.9d92fd53206c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446920#discussion_r2386325627
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpki-client/package.nix b/pkgs/by-name/rp/rpki-client/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pname = "rpki-client";
> +  version = "9.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "rpki-client";
> +    repo = "rpki-client-portable";
> +    rev = version;
> +    sha256 = "sha256-emwYvo4sayLOBMLuqwk+HiJfyZ+UsVh4wZsk6ol0k1M=";

```suggestion
    hash = "sha256-emwYvo4sayLOBMLuqwk+HiJfyZ+UsVh4wZsk6ol0k1M=";
```
