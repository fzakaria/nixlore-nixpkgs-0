From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Wed, 08 Apr 2026 07:44:04 +0000
Message-ID: <495731.rc3049869918@nixpkgs.nixlore.dev>
In-Reply-To: <495731.rc3048356854@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.rc3048356854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3049869918
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
> @@ -0,0 +1,453 @@
> [...]
> +
> +          tracker = mkOption {
> +            description = "This section defines the tags used based upon the tracker's URL.";
> +            type = attrsOf (submodule {
> +              options = {
> +                tag = mkOption {
> +                  type = either str (listOf str);
> +                  description = "The tracker tag or additional list of tags defined.";

Done.
