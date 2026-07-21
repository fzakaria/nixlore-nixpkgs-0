From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Squawker-vpn: init at 0.10.1
Date: Tue, 21 Jul 2026 15:37:46 +0000
Message-ID: <511846.rc3623518905@nixpkgs.nixlore.dev>
In-Reply-To: <511846.patch.1a337c2945fb@nixpkgs.nixlore.dev>
References: <511846@nixpkgs.nixlore.dev> <511846.patch.1a337c2945fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511846#discussion_r3623518905
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/squawker-vpn/package.nix b/pkgs/by-name/sq/squawker-vpn/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    mv $out/usr/bin/squawker-vpn $out/bin/
> +    substituteInPlace $out/usr/share/applications/squawker-vpn.desktop --replace "/usr/bin/squawker-vpn" "$out/bin/squawker-vpn"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://tryhackme.com/manage-account/access";

```suggestion
    homepage = "https://help.tryhackme.com/en/articles/14624182-squawker-vpn-frequently-asked-questions";
```
This page is accessible without logging in
