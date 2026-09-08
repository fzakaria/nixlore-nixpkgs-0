From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dnsvizor: init at 0-unstable-2026-09-12
Date: Tue, 08 Sep 2026 14:05:37 +0000
Message-ID: <559923.rc3958737006@nixpkgs.nixlore.dev>
In-Reply-To: <559923.patch.8850fdc68778@nixpkgs.nixlore.dev>
References: <559923@nixpkgs.nixlore.dev> <559923.patch.8850fdc68778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559923#discussion_r3958737006
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnsvizor/package.nix b/pkgs/by-name/dn/dnsvizor/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +    runHook preInstallCheck
> +    solo5-elftool query-abi $out/share/mirageos/dnsvizor.${target} | grep '"target": "${target}"'
> +    solo5-elftool query-manifest $out/share/mirageos/dnsvizor.${target} | grep '"type": "NET_BASIC"'
> +    runHook postInstallCheck
> +  '';
> +
> +  meta = {
> +    description = "A DNSmasq-like MirageOS unikernel";

```suggestion
    description = "DNSmasq-like MirageOS unikernel";
```
