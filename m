From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_3: init at 3.6.2-release.1727
Date: Thu, 01 Oct 2026 17:44:17 +0000
Message-ID: <541612.rc4158567842@nixpkgs.nixlore.dev>
In-Reply-To: <541612@nixpkgs.nixlore.dev>
References: <541612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541612#discussion_r4158567842
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/whisparr_3.nix b/nixos/tests/whisparr_3.nix
> @@ -0,0 +1,33 @@
> +{ lib, ... }: {

IMO this should be one abstract test used for both versions if at all possible.  Really it's testing the nixos module, and there's still only one of those.
