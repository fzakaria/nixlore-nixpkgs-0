From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mprisence: init at 1.2.4
Date: Tue, 12 Aug 2025 23:36:10 +0000
Message-ID: <432838.rc2271596117@nixpkgs.nixlore.dev>
In-Reply-To: <432838.patch.0c08b21a7484@nixpkgs.nixlore.dev>
References: <432838@nixpkgs.nixlore.dev> <432838.patch.0c08b21a7484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432838#discussion_r2271596117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mprisence/package.nix b/pkgs/by-name/mp/mprisence/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  buildInputs = [
> +    dbus
> +    openssl
> +  ];
> +
> +  meta = with lib; {
> +    description = "A highly customizable Discord Rich Presence for MPRIS media players on Linux ";

```suggestion
    description = "Highly customizable Discord Rich Presence for MPRIS media players on Linux";
```

see contributing guide
