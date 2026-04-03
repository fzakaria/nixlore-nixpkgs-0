From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.VST: 2.15 -> 2.16
Date: Fri, 03 Apr 2026 07:12:53 +0000
Message-ID: <495033.rc3031761368@nixpkgs.nixlore.dev>
In-Reply-To: <495033.rc3031750804@nixpkgs.nixlore.dev>
References: <495033@nixpkgs.nixlore.dev> <495033.rc3031750804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495033#discussion_r3031761368
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -253,8 +253,8 @@ let
>                with lib.versions;
>                lib.switch self.coq.version [
>                  {
> -                  case = range "8.19" "8.20";
> -                  out = "3.15";
> +                  case = range "9.0" "9.1";
> +                  out = "3.16";

Yes and I keep thinking that the best fix is simply to remove the above two lines.
Once done, let's update https://github.com/rocq-community/coq-nix-toolbox/pull/444 and hopefully we get a green CI and can finally merge this.
