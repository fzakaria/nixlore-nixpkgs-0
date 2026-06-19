From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttnn-visualizer: init 0.88.0
Date: Fri, 19 Jun 2026 20:58:00 +0000
Message-ID: <529591.rc3444540239@nixpkgs.nixlore.dev>
In-Reply-To: <529591.rc3444320178@nixpkgs.nixlore.dev>
References: <529591@nixpkgs.nixlore.dev> <529591.rc3444320178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529591#discussion_r3444540239
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttnn-visualizer/package.nix b/pkgs/by-name/tt/ttnn-visualizer/package.nix
> @@ -0,0 +1,223 @@
> [...]
> +          final.pandas
> +          final.matplotlib
> +        ];
> +
> +        pythonImportsCheck = [ "tt_perf_report" ];
> +      };
> +    };
> +  };

Should be able to make them be a package here, just as a separate commit. I would prefer to have both tt-perf-report and flask-cors as separate packages.
