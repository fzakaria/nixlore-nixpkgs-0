From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Thu, 28 May 2026 07:05:39 +0000
Message-ID: <512018.rc3315934618@nixpkgs.nixlore.dev>
In-Reply-To: <512018.patch.4d4952ae28c7@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.patch.4d4952ae28c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3315934618
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polkit-stdin-agent/package.nix b/pkgs/by-name/po/polkit-stdin-agent/package.nix

How much sense would an update script make here? Iirc without an update script the bot only updates packages if some other distro updates them first (via repology), but noone else has this packaged. Feel free to ignore/dismiss.


```suggestion
  passthru = {
    updateScript = nix-update-script { };
    tests = { inherit (nixosTests) nixos-rebuild-target-host; };
  }
```
