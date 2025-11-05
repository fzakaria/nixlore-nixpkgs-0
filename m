From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unpackelf: init at 2022.11.09
Date: Wed, 05 Nov 2025 04:47:22 +0000
Message-ID: <449590.rc2492938922@nixpkgs.nixlore.dev>
In-Reply-To: <449590.patch.7023e587848c@nixpkgs.nixlore.dev>
References: <449590@nixpkgs.nixlore.dev> <449590.patch.7023e587848c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449590#discussion_r2492938922
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unpackelf/package.nix b/pkgs/by-name/un/unpackelf/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    install -Dm555 unpackelf -t $out/bin
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/osm0sis/unpackelf";
> +    description = "Tool to unpack Sony ELF kernel format image variants";
> +    license = lib.licenses.free;

```suggestion
    license = lib.licenses.unfree;
```

No license specified in the repo, it would be best to mark this as unfree.
