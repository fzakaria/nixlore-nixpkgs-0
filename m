From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autopush-rs: init at 1.81.3
Date: Thu, 09 Jul 2026 12:54:31 +0000
Message-ID: <520214.rc3551714828@nixpkgs.nixlore.dev>
In-Reply-To: <520214.rc3551632870@nixpkgs.nixlore.dev>
References: <520214@nixpkgs.nixlore.dev> <520214.rc3551632870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520214#discussion_r3551714828
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autopush-rs/service-autoendpoint.nix b/pkgs/by-name/au/autopush-rs/service-autoendpoint.nix
> @@ -0,0 +1,98 @@
> [...]
> +  cfg = config.autoendpoint;
> +  tomlFmt = pkgs.formats.toml { };
> +in
> +{
> +  _class = "service";
> +  options = {
> +    package = lib.mkPackageOption pkgs "autopush-rs.out" { };
> +    autoendpoint = {

hmm, imo it is more convenient to have it in the service toplevel, but i don't have strong opinions on it (especially as one should rarely need to change the default). feel free to open a PR
