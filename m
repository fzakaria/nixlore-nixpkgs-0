From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Fri, 24 Oct 2025 04:31:15 +0000
Message-ID: <440052.rc2458833673@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2457003477@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2457003477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2458833673
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/concourse.nix b/nixos/tests/concourse.nix
> @@ -0,0 +1,324 @@
> [...]
> +        username = "concourse";
> +        database = "concourse";
> +        password = "random";
> +      in
> +      { config, pkgs, ... }:
> +      {
> +        users = {
> +          users.${config.services.concourse.web.user} = {

I don't know why but without a manually defined user the test doesn't work
