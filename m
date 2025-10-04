From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxsim: init at 0.4.36
Date: Sat, 04 Oct 2025 21:14:58 +0000
Message-ID: <445155.rc2404171219@nixpkgs.nixlore.dev>
In-Reply-To: <445155.patch.72de354de190@nixpkgs.nixlore.dev>
References: <445155@nixpkgs.nixlore.dev> <445155.patch.72de354de190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445155#discussion_r2404171219
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnxsim/default.nix b/pkgs/development/python-modules/onnxsim/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  pname = "onnxsim";
> +  version = "0.4.36";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    pname = "onnxsim";
> +    inherit version;
> +    sha256 = "sha256-bg7p1tSoMEK973MZ++WDUtn9pfJTOGvismfHwn8GOO4=";

```suggestion
    hash = "sha256-bg7p1tSoMEK973MZ++WDUtn9pfJTOGvismfHwn8GOO4=";
```
