From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scalecodec: init at 1.2.12
Date: Wed, 20 May 2026 18:23:47 +0000
Message-ID: <514638.rc3276216145@nixpkgs.nixlore.dev>
In-Reply-To: <514638.patch.a09a4f7465be@nixpkgs.nixlore.dev>
References: <514638@nixpkgs.nixlore.dev> <514638.patch.a09a4f7465be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514638#discussion_r3276216145
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalecodec/default.nix b/pkgs/development/python-modules/scalecodec/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "scalecodec" ];
> +
> +  meta = {
> +    description = "Python SCALE Codec Library";
> +    longDescription = "Substrate uses a lightweight and efficient encoding and decoding program to optimize how data is sent and received over the network. The program used to serialize and deserialize data is called the SCALE codec, with SCALE being an acronym for Simple Concatenated Aggregate Little-Endian.";

Nit: Consider wrapping `longDescription` for readability.
