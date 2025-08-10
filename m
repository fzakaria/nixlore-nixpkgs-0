From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protopedal: init at 2.5
Date: Sun, 10 Aug 2025 16:33:44 +0000
Message-ID: <432559.rc2265354411@nixpkgs.nixlore.dev>
In-Reply-To: <432559.patch.c70771cc5fa6@nixpkgs.nixlore.dev>
References: <432559@nixpkgs.nixlore.dev> <432559.patch.c70771cc5fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432559#discussion_r2265354411
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protopedal/package.nix b/pkgs/by-name/pr/protopedal/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +      Compatibility tool for sim racing pedals and force feedback steering wheels.
> +      Helps with wheel and pedal detection by creating virtual devices with extended capabilities.
> +      Facilitates merging devices, range adjustments, custom curves, button to axis and axis to button mappings.
> +    '';
> +    homepage = "https://gitlab.com/openirseny/protopedal";
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.rake5k ];
> +    mainProgram = "protopedal";

```suggestion
  meta = {
    description = "Compatibility tool for sim racing pedals and force feedback steering wheels";
    license = lib.licenses.eupl12;
    longDescription = ''
      Compatibility tool for sim racing pedals and force feedback steering wheels.
      Helps with wheel and pedal detection by creating virtual devices with extended capabilities.
      Facilitates merging devices, range adjustments, custom curves, button to axis and axis to button mappings.
    '';
    homepage = "https://gitlab.com/openirseny/protopedal";
    platforms = lib.platforms.linux;
    maintainers = [ lib.maintainers.rake5k ];
    mainProgram = "protopedal";
```
