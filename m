From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfire: init at 5.0.2
Date: Tue, 14 Oct 2025 05:58:50 +0000
Message-ID: <451865.rc2427994379@nixpkgs.nixlore.dev>
In-Reply-To: <451865.patch.0f5a6abff280@nixpkgs.nixlore.dev>
References: <451865@nixpkgs.nixlore.dev> <451865.patch.0f5a6abff280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451865#discussion_r2427994379
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfire/package.nix b/pkgs/by-name/op/openfire/package.nix

If we're gonna migrate this, we should also migrate [the module](https://github.com/ngi-nix/ngipkgs/blob/52c9ef70585f82d8b4992cf41d8604ee8f1eb715/projects/Openfire/module.nix), because the derivation itself can't do much. This said, I think we should hold this off until we create a NixOS test that thoroughly checks the functionality, else we risk silent breakage and even data loss.
