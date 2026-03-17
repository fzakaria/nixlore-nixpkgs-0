From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sshpiper: init at 1.5.3
Date: Tue, 17 Mar 2026 16:05:21 +0000
Message-ID: <497076.rc2947890808@nixpkgs.nixlore.dev>
In-Reply-To: <497076.patch.ae0ec96f91f5@nixpkgs.nixlore.dev>
References: <497076@nixpkgs.nixlore.dev> <497076.patch.ae0ec96f91f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497076#discussion_r2947890808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1500,6 +1500,7 @@ in
>    squid = runTest ./squid.nix;
>    ssh-agent-auth = runTest ./ssh-agent-auth.nix;
>    ssh-audit = runTest ./ssh-audit.nix;
> +  sshpiper = handleTest ./sshpiper.nix { };

Please use runTest
