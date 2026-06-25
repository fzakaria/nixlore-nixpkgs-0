From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Thu, 25 Jun 2026 17:11:48 +0000
Message-ID: <535319.rc3476253060@nixpkgs.nixlore.dev>
In-Reply-To: <535319.rc3476047601@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.rc3476047601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3476253060
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -669,7 +656,7 @@ in
>            listen_port = lib.mkDefault 6060;
>          };
>          cscli = {
> -          hub_branch = cfg.hub.branch;
> +          # hub_branch = cfg.hub.branch;

(this has been removed in a later commit, so I think it's fine to close this?)
