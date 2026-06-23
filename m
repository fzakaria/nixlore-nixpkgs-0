From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tack: init at 1.0.0; init module
Date: Tue, 23 Jun 2026 08:21:28 +0000
Message-ID: <533815.rc3458137696@nixpkgs.nixlore.dev>
In-Reply-To: <533815.patch.de643f257ba6@nixpkgs.nixlore.dev>
References: <533815@nixpkgs.nixlore.dev> <533815.patch.de643f257ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533815#discussion_r3458137696
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tack/package.nix b/pkgs/by-name/ta/tack/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "tack";
> +  version = "1.0.0";
> +  src = fetchFromGitHub {
> +    owner = "manic-systems";
> +    repo = "tack";
> +    tag = "v1.0.0";

```suggestion
    tag = "v${finalAttrs.version}";
```

And add finalAtrrs at the top ofc.
