From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {percona-server_8_0, percona-xtrabackup_8_0}: drop as it's EOL soon
Date: Mon, 20 Apr 2026 06:57:06 +0000
Message-ID: <508412.rc3108787613@nixpkgs.nixlore.dev>
In-Reply-To: <508412.rc3065225011@nixpkgs.nixlore.dev>
References: <508412@nixpkgs.nixlore.dev> <508412.rc3065225011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508412#discussion_r3108787613
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/percona-server/default.nix b/pkgs/servers/sql/percona-server/default.nix
> @@ -1,12 +1,4 @@
>  pkgs: {
> -  # old lts
> -  percona-server_8_0 = pkgs.callPackage ./8_0.nix {
> -    inherit (pkgs.darwin) developer_cmds DarwinTools;
> -    boost = pkgs.boost177; # Configure checks for specific version.
> -    icu = pkgs.icu69;

done
