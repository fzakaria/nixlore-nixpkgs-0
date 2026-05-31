From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] semcode: init at 0.1.1
Date: Sun, 31 May 2026 00:11:09 +0000
Message-ID: <519458.rc3329496073@nixpkgs.nixlore.dev>
In-Reply-To: <519458.patch.d8d27afe4cb1@nixpkgs.nixlore.dev>
References: <519458@nixpkgs.nixlore.dev> <519458.patch.d8d27afe4cb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519458#discussion_r3329496073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/semcode/package.nix b/pkgs/by-name/se/semcode/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +  buildInputs = [
> +    openssl
> +    protobufc
> +  ];
> +  __structuredAttrs = true;
> +  cargoHash = "sha256-xOIaoOaHWYhV9z3IoIAfAaRd+AbVBuX8VKomfuFN2QM=";
> +  meta = {

```suggestion
  };

  nativeBuildInputs = [
    pkg-config
    protobuf
  ];

  checkFlags = [
    # git test requires network connectivity
    "--skip=git"
  ];

  buildInputs = [
    openssl
    protobufc
  ];

  __structuredAttrs = true;

  cargoHash = "sha256-xOIaoOaHWYhV9z3IoIAfAaRd+AbVBuX8VKomfuFN2QM=";

  meta = {
```
