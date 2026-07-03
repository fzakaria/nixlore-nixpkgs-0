From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moonlight-qt: add module
Date: Fri, 03 Jul 2026 22:03:21 +0000
Message-ID: <537882.rc3521975848@nixpkgs.nixlore.dev>
In-Reply-To: <537882.patch.3b93c072014c@nixpkgs.nixlore.dev>
References: <537882@nixpkgs.nixlore.dev> <537882.patch.3b93c072014c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537882#discussion_r3521975848
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/moonlight-qt.nix b/nixos/modules/programs/moonlight-qt.nix
> @@ -0,0 +1,39 @@
> [...]
> +}:
> +
> +let
> +  cfg = config.programs.moonlight-qt;
> +in
> +{
> +  options.programs.moonlight-qt = {
> +    enable = lib.mkEnableOption "Moonlight Qt";

Please add a few more words, like "[...], a client for playing your PC games on almost any device". This helps so much with discoverability, IMHO.
