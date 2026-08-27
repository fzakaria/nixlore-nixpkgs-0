From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/upki: symlink upki config file in etc
Date: Thu, 27 Aug 2026 18:52:05 +0000
Message-ID: <554750.rc3874894943@nixpkgs.nixlore.dev>
In-Reply-To: <554750.rc3873643938@nixpkgs.nixlore.dev>
References: <554750@nixpkgs.nixlore.dev> <554750.rc3873643938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554750#discussion_r3874894943
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/upki.nix b/nixos/modules/programs/upki.nix
> @@ -56,9 +58,10 @@ in

If they choose to go out of their way to set `config.environment.etc."upki/config.toml".source` to null, I think it's fine to expect them to set `restartTriggers` to null as well. As long as the module config unconditionally sets the config file, you're free to unconditionally set it here too
