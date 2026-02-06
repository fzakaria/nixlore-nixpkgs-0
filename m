From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paqet: init at 1.0.0-alpha.13
Date: Fri, 06 Feb 2026 01:09:25 +0000
Message-ID: <487000.rc2771796055@nixpkgs.nixlore.dev>
In-Reply-To: <487000.patch.30247bdf3d44@nixpkgs.nixlore.dev>
References: <487000@nixpkgs.nixlore.dev> <487000.patch.30247bdf3d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487000#discussion_r2771796055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paqet/package.nix b/pkgs/by-name/pa/paqet/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  vendorHash = "sha256-Vf3bKdhlM4vqzBv5RAwHeShGHudEh1VNTCFxAL/cwLw=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +  buildInputs = [ libpcap ];
> +
> +  postInstall = ''
> +    mv $out/bin/cmd $out/bin/${pname}

```suggestion
    mv $out/bin/cmd $out/bin/paqet
```
