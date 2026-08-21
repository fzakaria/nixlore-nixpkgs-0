From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fasmarm: init at 1.44
Date: Fri, 21 Aug 2026 04:52:19 +0000
Message-ID: <553383.rc3827351137@nixpkgs.nixlore.dev>
In-Reply-To: <553383.patch.50eba766e6e4@nixpkgs.nixlore.dev>
References: <553383@nixpkgs.nixlore.dev> <553383.patch.50eba766e6e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553383#discussion_r3827351137
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fasmarm/package.nix b/pkgs/by-name/fa/fasmarm/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    mainProgram = "fasmarm";
> +    maintainers = with lib.maintainers; [ evanwporter ];
> +    platforms = [
> +      "x86_64-linux"
> +      "i686-linux"
> +    ];
> +  };
> +})

```suggestion
}
```
