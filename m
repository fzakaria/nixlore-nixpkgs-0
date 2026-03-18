From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] simplyplural-cli: init at 0.1.1
Date: Wed, 18 Mar 2026 01:51:58 +0000
Message-ID: <499520.rc2950411247@nixpkgs.nixlore.dev>
In-Reply-To: <499520.r3964573911@nixpkgs.nixlore.dev>
References: <499520@nixpkgs.nixlore.dev> <499520.r3964573911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499520#discussion_r2950411247
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplyplural-cli/package.nix b/pkgs/by-name/si/simplyplural-cli/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A command-line interface for SimplyPlural";
> +    homepage = "https://github.com/SiteRelEnby/simplyplural-cli";
> +    license = licenses.lgpl21Only;
> +    maintainers = with maintainers; [ oricat ];
> +  };

```suggestion
  meta = {
    description = "CLI for the Simply Plural app";
    homepage = "https://github.com/SiteRelEnby/simplyplural-cli";
    license = lib.licenses.lgpl21Only;
    maintainers = with lib.maintainers; [ oricat ];
  };
```
