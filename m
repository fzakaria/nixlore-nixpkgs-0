From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noriskclient-launcher: init at 0.6.14
Date: Sat, 29 Nov 2025 01:28:25 +0000
Message-ID: <464650.rc2572708311@nixpkgs.nixlore.dev>
In-Reply-To: <464650.patch.8784eec75174@nixpkgs.nixlore.dev>
References: <464650@nixpkgs.nixlore.dev> <464650.patch.8784eec75174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464650#discussion_r2572708311
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noriskclient-launcher/package.nix b/pkgs/by-name/no/noriskclient-launcher/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    lib.makeLibraryPath [
> +      addDriverRunpath.driverLink
> +
> +      libayatana-appindicator
> +
> +      # glfw
> +      libGL
> +      libGL

```suggestion
      libGL
```
