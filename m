From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libperseus-sdr: init at 0.8.2
Date: Tue, 20 Oct 2026 08:47:08 +0000
Message-ID: <576256.rc4323127295@nixpkgs.nixlore.dev>
In-Reply-To: <576256.patch.9dc5708ae7b1@nixpkgs.nixlore.dev>
References: <576256@nixpkgs.nixlore.dev> <576256.patch.9dc5708ae7b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576256#discussion_r4323127295
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdrpp/package.nix b/pkgs/by-name/sd/sdrpp/package.nix
> @@ -28,8 +28,8 @@
>    limesdr_source ? true,
>    limesuite,
>    network_source ? true,
> -  # needs libperseus-sdr, not yet available in nixpks
> -  perseus_source ? false,
> +  perseus_source ? true,

Can we default it to `false`? I don't think it's a responsible choice to install 6-years old software by default. The attack vector might be limited, but still...
