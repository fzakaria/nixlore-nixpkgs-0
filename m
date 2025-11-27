From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] home-assistant: 2025.11.3 -> 2025.12.0
Date: Thu, 27 Nov 2025 02:42:12 +0000
Message-ID: <465435.rc2567005648@nixpkgs.nixlore.dev>
In-Reply-To: <465435.rc2566775811@nixpkgs.nixlore.dev>
References: <465435@nixpkgs.nixlore.dev> <465435.rc2566775811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465435#discussion_r2567005648
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -263,18 +260,6 @@ let
>          };
>        };
>  
> -      # xmltodict>=1.0 not compatible with georss-client and aio-georss-client
> -      # https://github.com/exxamalte/python-aio-georss-client/issues/63
> -      xmltodict = super.xmltodict.overridePythonAttrs rec {

https://github.com/NixOS/nixpkgs/pull/465474
