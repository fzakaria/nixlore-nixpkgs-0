From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Sysd-manager: init at 2.20.10
Date: Wed, 12 Aug 2026 22:12:58 +0000
Message-ID: <551594.rc3770728071@nixpkgs.nixlore.dev>
In-Reply-To: <551594.patch.3cdd5c16d501@nixpkgs.nixlore.dev>
References: <551594@nixpkgs.nixlore.dev> <551594.patch.3cdd5c16d501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551594#discussion_r3770728071
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysd-manager/package.nix b/pkgs/by-name/sy/sysd-manager/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +      cp -r "./target/locale" "$out/share/"
> +    '';
> +
> +  meta = {
> +    description = "A systemd GUI to manage service, timer, socket and other units.";
> +    homepage = "https://github.com/plrigaux/sysd-manager";
> +    license = lib.licenses.gpl3Plus;

```suggestion
    license = lib.licenses.gpl3Only;
```
I see that you're the upstream author, but the repo makes it look like it's only GPLv3.  I just wanted to confirm.
