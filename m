From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-vibe: 2.15.0 -> 2.16.1
Date: Wed, 17 Jun 2026 20:56:12 +0000
Message-ID: <532272.rc3431402815@nixpkgs.nixlore.dev>
In-Reply-To: <532272.rc3423413569@nixpkgs.nixlore.dev>
References: <532272@nixpkgs.nixlore.dev> <532272.rc3423413569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532272#discussion_r3431402815
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
> @@ -22,21 +22,32 @@ let
>            hash = "sha256-1KVy9s+zjlB4w7E45PMCWRxPus24bgBmmM3k2R9d+Jg=";
>          };
>        });
> +      opentelemetry-exporter-otlp-proto-http =

We do override opentelemetry-api, so that's the culprit.
