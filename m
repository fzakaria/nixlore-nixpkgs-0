From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] percona-server_9_7: init at 9.7.2-3
Date: Mon, 16 Nov 2026 13:44:43 +0000
Message-ID: <588938.rc4586498591@nixpkgs.nixlore.dev>
In-Reply-To: <588938.patch.909650687f2c@nixpkgs.nixlore.dev>
References: <588938@nixpkgs.nixlore.dev> <588938.patch.909650687f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588938#discussion_r4586498591
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/percona-server/default.nix b/pkgs/servers/sql/percona-server/default.nix
> @@ -1,8 +1,11 @@
> -pkgs: {
> -  percona-server_8_4 = pkgs.callPackage ./8_4.nix {
> -    inherit (pkgs.darwin) developer_cmds DarwinTools;
> -    # newer versions cause linking failures against `libabsl_spinlock_wait`
> -    protobuf = pkgs.protobuf_21;

Great to see that we can get rid off this pinning.
