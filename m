From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-vibe: 2.15.0 -> 2.16.1
Date: Tue, 16 Jun 2026 20:29:22 +0000
Message-ID: <532272.rc3423831111@nixpkgs.nixlore.dev>
In-Reply-To: <532272.rc3423413569@nixpkgs.nixlore.dev>
References: <532272@nixpkgs.nixlore.dev> <532272.rc3423413569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532272#discussion_r3423831111
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
> @@ -22,21 +22,32 @@ let
>            hash = "sha256-1KVy9s+zjlB4w7E45PMCWRxPus24bgBmmM3k2R9d+Jg=";
>          };
>        });
> +      opentelemetry-exporter-otlp-proto-http =

I couldn't replicate the error on our regular `opentelemetry-exporter-otlp-proto-http` package. I suspect the error from happening only in this overlay context.
