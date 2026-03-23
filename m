From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.VST: 2.15 -> 2.16
Date: Mon, 23 Mar 2026 15:43:54 +0000
Message-ID: <495033.rc2975889564@nixpkgs.nixlore.dev>
In-Reply-To: <495033.rc2973267090@nixpkgs.nixlore.dev>
References: <495033@nixpkgs.nixlore.dev> <495033.rc2973267090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495033#discussion_r2975889564
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -247,6 +247,10 @@ let
>              version =
>                with lib.versions;
>                lib.switch self.coq.version [
> +                {
> +                  case = range "9.0" "9.1";
> +                  out = "3.16";
> +                }

I think Pierre is wrong here. nixpkgs knows about CompCert 3.16.

Apart from that, yes, let’s set the IGNORE… variables.
