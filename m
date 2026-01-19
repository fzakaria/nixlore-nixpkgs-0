From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.stdcompat: 19 -> 21.1
Date: Mon, 19 Jan 2026 12:59:58 +0000
Message-ID: <480830.rc2704685196@nixpkgs.nixlore.dev>
In-Reply-To: <480830.patch.5e9048847dd6@nixpkgs.nixlore.dev>
References: <480830@nixpkgs.nixlore.dev> <480830.patch.5e9048847dd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480830#discussion_r2704685196
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/stdcompat/default.nix b/pkgs/development/ocaml-modules/stdcompat/default.nix

Please fix this line: the value of `minimalOCamlVersion` should be at least `"4.11"` I think.
