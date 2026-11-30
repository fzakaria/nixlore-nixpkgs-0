From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omd: 1.3.4 -> 2.0.0.alpha4
Date: Mon, 30 Nov 2026 09:52:38 +0000
Message-ID: <589518.rc4737418313@nixpkgs.nixlore.dev>
In-Reply-To: <589518.patch.f9e6905661de@nixpkgs.nixlore.dev>
References: <589518@nixpkgs.nixlore.dev> <589518.patch.f9e6905661de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589518#discussion_r4737418313
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix

The `omd` derivation has no `minimalOCamlVersion` attribute.  And setting it here has no effect. Please change the argument to `buildDunePackage` instead.
