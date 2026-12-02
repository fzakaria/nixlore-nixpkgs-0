From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emerge: 2.8.9 -> 3.0.8
Date: Wed, 02 Dec 2026 14:27:41 +0000
Message-ID: <589464.rc4771086005@nixpkgs.nixlore.dev>
In-Reply-To: <589464.patch.4c6194dae8a8@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev> <589464.patch.4c6194dae8a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464#discussion_r4771086005
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emerge-aasds/default.nix b/pkgs/development/python-modules/emerge-aasds/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  buildInputs = [
> +    apple-sdk_26
> +  ];

Is this specific sdk needed or does the default work?
