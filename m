From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osv-detector: 0.11.1 -> 0.16.2
Date: Mon, 10 Aug 2026 06:31:05 +0000
Message-ID: <451364.rc3747131807@nixpkgs.nixlore.dev>
In-Reply-To: <451364.patch.df99157c5f41@nixpkgs.nixlore.dev>
References: <451364@nixpkgs.nixlore.dev> <451364.patch.df99157c5f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451364#discussion_r3747131807
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osv-detector/package.nix b/pkgs/by-name/os/osv-detector/package.nix
> @@ -8,41 +8,24 @@
> [...]
> -        "TestRun_ParseAsSpecific"
> -        "TestRun_Configs"
> -      ];
> -    in
> -    [
> -      "-skip"
> -      "${builtins.concatStringsSep "|" skippedTests}"
> -    ];

Please mention the tests which are failing. I highly doubt that all tests require network access now.
