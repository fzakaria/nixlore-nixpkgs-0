From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] victoriatraces: init at 0.2.0
Date: Fri, 12 Sep 2025 08:29:49 +0000
Message-ID: <441750.rc2343423977@nixpkgs.nixlore.dev>
In-Reply-To: <441750.rc2337472933@nixpkgs.nixlore.dev>
References: <441750@nixpkgs.nixlore.dev> <441750.rc2337472933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441750#discussion_r2343423977
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victoriatraces.nix b/nixos/modules/services/databases/victoriatraces.nix
> @@ -0,0 +1,173 @@
> [...]
> +    "-httpAuth.password=file://%d/basic_auth_password"
> +  ];
> +in
> +{
> +  options.services.victoriatraces = {
> +    enable = mkEnableOption "VictoriaTraces is an open source distributed traces storage and query engine from VictoriaMetrics";
> +    package = mkPackageOption pkgs "victoriatraces" { };
> +    listenAddress = mkOption {

i think its non-blocking. just something i would personally like to see for consistency
