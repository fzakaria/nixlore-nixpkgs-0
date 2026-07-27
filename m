From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: verify that capabilities strings are valid
Date: Mon, 27 Jul 2026 12:59:17 +0000
Message-ID: <502310.rc3657272454@nixpkgs.nixlore.dev>
In-Reply-To: <502310.rc3655464882@nixpkgs.nixlore.dev>
References: <502310@nixpkgs.nixlore.dev> <502310.rc3655464882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502310#discussion_r3657272454
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -363,6 +363,7 @@ in
>      system.checks = lib.singleton (
>        pkgs.runCommand "ensure-all-wrappers-paths-exist"

Agreed that caching this is probably silly as it should be quite fast. Changed.
