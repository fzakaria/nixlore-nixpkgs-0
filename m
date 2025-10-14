From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-pray: init at 0.1.13
Date: Tue, 14 Oct 2025 13:32:41 +0000
Message-ID: <451927.rc2429210333@nixpkgs.nixlore.dev>
In-Reply-To: <451927.patch.16a7364da6b6@nixpkgs.nixlore.dev>
References: <451927@nixpkgs.nixlore.dev> <451927.patch.16a7364da6b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451927#discussion_r2429210333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-pray/package.nix b/pkgs/by-name/go/go-pray/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  vendorHash = "sha256-qMTg2Vsk0nte1O8sbNWN5CCCpgpWLvcb2RuGMoEngYE=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    alsa-lib
> +    installShellFiles
> +  ];

```suggestion
    installShellFiles
  ];
  
  buildInputs = [
    alsa-lib
  ];
```

wait, alsa-lib is already in buildInputs below. Why do we need both? is there an alsa-config script or so?

also lets keep the inputs together
