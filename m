From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nora caching proxy
Date: Sun, 18 Oct 2026 17:31:36 +0000
Message-ID: <572563.rc4307985434@nixpkgs.nixlore.dev>
In-Reply-To: <572563.patch.9dd64d60bffd@nixpkgs.nixlore.dev>
References: <572563@nixpkgs.nixlore.dev> <572563.patch.9dd64d60bffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572563#discussion_r4307985434
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nora/package.nix b/pkgs/by-name/no/nora/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  doCheck = true;
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "NORA Artifact Registry";
> +    longDescription = "Lightweight multi-format artifact registry supporting Docker, Maven, npm, and more.";
> +    homepage = "https://github.com/getnora-io/nora";

```suggestion
    homepage = "https://getnora.dev";
```
