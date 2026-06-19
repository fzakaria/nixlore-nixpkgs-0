From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttnn-visualizer: init 0.88.0
Date: Fri, 19 Jun 2026 19:48:13 +0000
Message-ID: <529591.rc3444329759@nixpkgs.nixlore.dev>
In-Reply-To: <529591.patch.c49e8d5ec1c1@nixpkgs.nixlore.dev>
References: <529591@nixpkgs.nixlore.dev> <529591.patch.c49e8d5ec1c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529591#discussion_r3444329759
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttnn-visualizer/package.nix b/pkgs/by-name/tt/ttnn-visualizer/package.nix
> @@ -0,0 +1,223 @@
> [...]
> +        pname = "flask-static-digest";
> +        version = "0.4.1";
> +        pyproject = true;
> +
> +        src = fetchPypi {
> +          pname = "flask_static_digest";
> +          inherit version;
> +          sha256 = "a6b38e953a4cfaac092e0ae40feea82a4f098bfac50969cefc48d4a9e7492e14";

```suggestion
          hash = "a6b38e953a4cfaac092e0ae40feea82a4f098bfac50969cefc48d4a9e7492e14";
```

Weird hash here too
