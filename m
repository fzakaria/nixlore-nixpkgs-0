From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Sat, 25 Oct 2025 07:11:03 +0000
Message-ID: <440052.rc2462629717@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2456995392@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2456995392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2462629717
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concourse/elm-srcs.nix b/pkgs/by-name/co/concourse/elm-srcs.nix
> @@ -0,0 +1,157 @@
> [...]
> +    version = "1.0.3";
> +  };
> +
> +  "elm-community/graph" = {
> +    sha256 = "1rwsq2126q0rb4vmy95ajxfm3m063d6lw0p90d510nzcrbm9bxbc";
> +    version = "6.0.0";
> +  };
> +

Also, the update script uses `elm2nix`, which generate sthe newlines in between each entry. Next time this package is updated, these newlines will show up again.
