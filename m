From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsmb2: init at 6.2
Date: Sat, 21 Feb 2026 00:16:37 +0000
Message-ID: <492526.rc2835567367@nixpkgs.nixlore.dev>
In-Reply-To: <492526.patch.9c3648292120@nixpkgs.nixlore.dev>
References: <492526@nixpkgs.nixlore.dev> <492526.patch.9c3648292120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492526#discussion_r2835567367
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsmb2/package.nix b/pkgs/by-name/li/libsmb2/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  postInstall = ''
> +    mv $out/lib/cmake/libsmb2/libsmb2-config-version.cmake $out/lib/cmake/libsmb2/libsmb2-config.cmake
> +  '';
> +
> +  meta = {
> +    description = "Libsmb2 is a userspace client/server library for accessing or serving
> +SMB2/SMB3 shares on a network.";

```suggestion
    description = "Userspace client/server library for accessing or serving SMB2/SMB3 shares on a network";
```
