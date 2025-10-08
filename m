From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshp: init at v1.1.3
Date: Wed, 08 Oct 2025 00:06:53 +0000
Message-ID: <440151.rc2412205718@nixpkgs.nixlore.dev>
In-Reply-To: <440151.patch.9e6100da4881@nixpkgs.nixlore.dev>
References: <440151@nixpkgs.nixlore.dev> <440151.patch.9e6100da4881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440151#discussion_r2412205718
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshp/package.nix b/pkgs/by-name/ss/sshp/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Parallel SSH Executor";
> +    homepage = "https://github.com/bahamas10/sshp";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ linbreux ];
> +  };

`platforms` and `mainProgram` should be set, `with lib;` also shouldn't be used (#208242)
