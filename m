From: "poyo86" <poyo86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualgamepad-pc: init at 0.4.1
Date: Tue, 13 Jan 2026 10:45:36 +0000
Message-ID: <473749.rc2685848084@nixpkgs.nixlore.dev>
In-Reply-To: <473749.rc2684938997@nixpkgs.nixlore.dev>
References: <473749@nixpkgs.nixlore.dev> <473749.rc2684938997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473749#discussion_r2685848084
X-GitHub-Login: poyo86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virtualgamepad-pc/package.nix b/pkgs/by-name/vi/virtualgamepad-pc/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  };
> +
> +  VGP_Data_Exchange = fetchFromGitHub {
> +    owner = "kitswas";
> +    repo = "VGP_Data_Exchange";
> +    rev = "3b1496d03f841b229741b5b4eb6e127ef88ad8a3";
> +    hash = "sha256-NW6HbDzBDoQ6MwN749imgmqZhtHC/QpQ9kL03H8tF5U=";
> +  };

```suggestion
  passthru.VGP_Data_Exchange = fetchFromGitHub {
    owner = "kitswas";
    repo = "VGP_Data_Exchange";
    rev = "3b1496d03f841b229741b5b4eb6e127ef88ad8a3";
    hash = "sha256-NW6HbDzBDoQ6MwN749imgmqZhtHC/QpQ9kL03H8tF5U=";
  };
```
Like this? What is passthru for?
