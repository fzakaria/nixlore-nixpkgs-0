From: "0xzer0x" <0xzer0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-pray: init at 0.1.13
Date: Tue, 14 Oct 2025 13:52:13 +0000
Message-ID: <451927.rc2429288279@nixpkgs.nixlore.dev>
In-Reply-To: <451927.rc2429210333@nixpkgs.nixlore.dev>
References: <451927@nixpkgs.nixlore.dev> <451927.rc2429210333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451927#discussion_r2429288279
X-GitHub-Login: 0xzer0x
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

Thanks for pointing this out, I removed it from the `nativeBuildInputs` but I require it as a runtime dependency so I will have to leave it in `buildInputs`.
