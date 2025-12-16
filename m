From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: replace `with` with `inherit` for clarity
Date: Tue, 16 Dec 2025 20:29:26 +0000
Message-ID: <471438.r3584827455@nixpkgs.nixlore.dev>
In-Reply-To: <471438@nixpkgs.nixlore.dev>
References: <471438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471438#pullrequestreview-3584827455
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Makes sense, thank you.
Tested with `nixos-rebuild build-vm` with
```nix
{ pkgs, ... }: {
  console.useXkbConfig = true;
  services.xserver.xkb.layout = "it";
  users.users.root.password = "root";
  services.getty.autologinUser = "root";
}
```

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
