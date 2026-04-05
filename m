From: "cashmeredev" <cashmeredev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sshpiper: init at 1.5.3
Date: Sun, 05 Apr 2026 19:15:29 +0000
Message-ID: <497076.rc3037244088@nixpkgs.nixlore.dev>
In-Reply-To: <497076.rc2947890808@nixpkgs.nixlore.dev>
References: <497076@nixpkgs.nixlore.dev> <497076.rc2947890808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497076#discussion_r3037244088
X-GitHub-Login: cashmeredev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1500,6 +1500,7 @@ in
>    squid = runTest ./squid.nix;
>    ssh-agent-auth = runTest ./ssh-agent-auth.nix;
>    ssh-audit = runTest ./ssh-audit.nix;
> +  sshpiper = handleTest ./sshpiper.nix { };

Fixed.
