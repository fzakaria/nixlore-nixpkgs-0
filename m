From: "Anderssorby" <Anderssorby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relibc: init
Date: Tue, 30 Dec 2025 08:21:09 +0000
Message-ID: <475237.rc2652490120@nixpkgs.nixlore.dev>
In-Reply-To: <475237.rc2652371298@nixpkgs.nixlore.dev>
References: <475237@nixpkgs.nixlore.dev> <475237.rc2652371298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475237#discussion_r2652490120
X-GitHub-Login: Anderssorby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/redox-os/libc/default.nix b/pkgs/os-specific/redox-os/libc/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    expect
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://gitlab.redox-os.org/redox-os/relibc";
> +    description = "C Library in Rust for Redox and Linux";
> +    license = licenses.mit;
> +    maintainers = [ lib.teams.redox ];

Solved by
https://github.com/NixOS/nixpkgs/pull/475235
