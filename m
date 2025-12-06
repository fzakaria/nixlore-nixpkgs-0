From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unpackelf: init at 2022.11.09
Date: Sat, 06 Dec 2025 18:40:55 +0000
Message-ID: <449590.rc2595246829@nixpkgs.nixlore.dev>
In-Reply-To: <449590.rc2492938922@nixpkgs.nixlore.dev>
References: <449590@nixpkgs.nixlore.dev> <449590.rc2492938922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449590#discussion_r2595246829
X-GitHub-Login: ungeskriptet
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

I have tried contacting the developer about this and unfortunately they haven't replied to my e-mail.

I have changed the license unfree.
