From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lelwel: init at 0.10.0
Date: Sun, 17 Aug 2025 21:36:03 +0000
Message-ID: <434545.rc2281029164@nixpkgs.nixlore.dev>
In-Reply-To: <434545.patch.f97b7d9f07e3@nixpkgs.nixlore.dev>
References: <434545@nixpkgs.nixlore.dev> <434545.patch.f97b7d9f07e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434545#discussion_r2281029164
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lelwel/package.nix b/pkgs/by-name/le/lelwel/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    '';
> +    homepage = "https://github.com/0x2a-42/lelwel";
> +    mainProgram = "llw";
> +    license = [
> +      lib.licenses.mit
> +      lib.licenses.asl20
> +    ];
> +    maintainers = [ lib.maintainers.kpbaks ];

```suggestion
    maintainers = with lib.maintainers; [ kpbaks ];
    license = with lib.licenses; [
      asl20 # OR
      mit
    ];
```

Cleanup
