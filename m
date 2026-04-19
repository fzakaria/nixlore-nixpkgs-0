From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] apache-airflow: 3.1.7 - > 3.2.1
Date: Sun, 19 Apr 2026 21:32:40 +0000
Message-ID: <511550.rc3107540469@nixpkgs.nixlore.dev>
In-Reply-To: <511550@nixpkgs.nixlore.dev>
References: <511550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511550#discussion_r3107540469
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -466,6 +466,8 @@ let
>                # fail on openssl 3.6.0
>                "test-http2-server-unknown-protocol"
>                "test-tls-ocsp-callback"
> +              "test-tls-alert-handling"
> +              "test-tls-junk-server"

Those have been already dealt with in https://github.com/NixOS/nixpkgs/pull/510554
