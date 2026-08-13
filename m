From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains.*: move pkgs to by-name
Date: Thu, 13 Aug 2026 21:31:25 +0000
Message-ID: <551369.rc3779252182@nixpkgs.nixlore.dev>
In-Reply-To: <551369.patch.e76f845b53b2@nixpkgs.nixlore.dev>
References: <551369@nixpkgs.nixlore.dev> <551369.patch.e76f845b53b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551369#discussion_r3779252182
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -1,128 +1,67 @@
> [...]
> +  mps = lib.warnOnInstantiate "'jetbrains.mps' has been renamed to/replaced by 'jetbrains-mps'" jetbrains-mps;
> +  phpstorm = lib.warnOnInstantiate "'jetbrains.phpstorm' has been renamed to/replaced by 'phpstorm'" phpstorm;
> +  pycharm = lib.warnOnInstantiate "'jetbrains.pycharm' has been renamed to/replaced by 'pycharm'" pycharm;
> +  pycharm-oss = lib.warnOnInstantiate "'jetbrains.pycharm-oss' has been renamed to/replaced by 'pycharm-oss'" pycharm-oss;
> +  rider = lib.warnOnInstantiate "'jetbrains.rider' has been renamed to/replaced by 'rider'" rider;
> +  ruby-mine = lib.warnOnInstantiate "'jetbrains.ruby-mine' has been renamed to/replaced by 'ruby-mine'" ruby-mine;
> +  rust-rover = lib.warnOnInstantiate "'jetbrains.rust-rover' has been renamed to/replaced by 'rust-rover'" rust-rover;
> +  webstorm = lib.warnOnInstantiate "'jetbrains.webstorm' has been renamed to/replaced by 'webstorm'" webstorm;

Like other renamed, we probably want to do implicit -> warn -> remove using the script.
