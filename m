From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.bpg_proxmox: init at 0.84.1
Date: Sun, 12 Oct 2025 03:13:09 +0000
Message-ID: <447750.rc2423306974@nixpkgs.nixlore.dev>
In-Reply-To: <447750.patch.f26770b12e9a@nixpkgs.nixlore.dev>
References: <447750@nixpkgs.nixlore.dev> <447750.patch.f26770b12e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447750#discussion_r2423306974
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -117,13 +117,13 @@ let
>        removed = name: date: throw "the ${name} terraform provider removed from nixpkgs on ${date}";
>      in
>      lib.optionalAttrs config.allowAliases {
> -      _assert = archived "_assert" "2025/10";

These archived providers have been removed so they don't need to be namespaced.
