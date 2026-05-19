From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: ExecStartPre hub update fails in hermetic VMs, cascades to permanent EACCES via bouncer-register StateDirectory
Date: Tue, 19 May 2026 16:28:30 +0000
Message-ID: <520206.c4489849762@nixpkgs.nixlore.dev>
In-Reply-To: <520206@nixpkgs.nixlore.dev>
References: <520206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520206#issuecomment-4489849762
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There has been a rewrite of the crowdsec module: https://github.com/NixOS/nixpkgs/pull/446307

Could you please try that one out?

> @n0emis @aldoborrero (cf. nixos/modules/services/security/crowdsec.nix maintainers field — please update mention if maintainership has changed)

Also note: Please ping the maintainers before ;)
