From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerion: init at 0.3.2
Date: Sun, 19 Jul 2026 10:50:56 +0000
Message-ID: <521267.rc3610405090@nixpkgs.nixlore.dev>
In-Reply-To: <521267.patch.6f542178213c@nixpkgs.nixlore.dev>
References: <521267@nixpkgs.nixlore.dev> <521267.patch.6f542178213c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521267#discussion_r3610405090
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerion/package.nix b/pkgs/by-name/ae/aerion/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  );
> +
> +  meta = with lib; {
> +    description = "An Open Source Lightweight E-Mail Client";
> +    homepage = "https://github.com/hkdb/aerion";
> +    license = licenses.asl20;
> +    mainProgram = "aerion";
> +    maintainers = with maintainers; [ curious ];

```suggestion
    maintainers = with lib.maintainers; [ curious ];
```
