From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprq: init at 2.4
Date: Thu, 09 Jul 2026 14:34:29 +0000
Message-ID: <445748.rc3552436466@nixpkgs.nixlore.dev>
In-Reply-To: <445748.patch.fdb325008080@nixpkgs.nixlore.dev>
References: <445748@nixpkgs.nixlore.dev> <445748.patch.fdb325008080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445748#discussion_r3552436466
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jp/jprq/package.nix b/pkgs/by-name/jp/jprq/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    mv $out/bin/cli $out/bin/jprq
> +  '';
> +
> +  meta = {
> +    description = "Free and open tool for exposing local servers to public network";
> +    homepage = "https://jprq.io";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ mmkamron ];

```suggestion
    maintainers = with lib.maintainers; [ mmkamron ];
    mainProgram = "jprq";
```
