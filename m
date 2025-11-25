From: "antonjah" <antonjah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ssm: init at 1.0.1
Date: Tue, 25 Nov 2025 13:08:45 +0000
Message-ID: <464502.rc2559933084@nixpkgs.nixlore.dev>
In-Reply-To: <464502.rc2559878239@nixpkgs.nixlore.dev>
References: <464502@nixpkgs.nixlore.dev> <464502.rc2559878239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464502#discussion_r2559933084
X-GitHub-Login: antonjah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssm/package.nix b/pkgs/by-name/ss/ssm/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +      It provides an intuitive way to add, edit, and connect to SSH hosts directly from the command line.
> +      Key features include fuzzy search for quick host selection, support for SSH config files,
> +      and integration with tmux for session management. Built with simplicity and efficiency in mind,
> +      SSM helps streamline SSH workflows for developers and system administrators.
> +    '';
> +    homepage = "https://github.com/antonjah/ssm";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ antonjah ];

Implemented.
