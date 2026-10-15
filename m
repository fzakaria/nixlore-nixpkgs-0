From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gridcraft: init at 0.7.0
Date: Thu, 15 Oct 2026 09:48:28 +0000
Message-ID: <572121.rc4281487708@nixpkgs.nixlore.dev>
In-Reply-To: <572121.patch.b33ffc74d406@nixpkgs.nixlore.dev>
References: <572121@nixpkgs.nixlore.dev> <572121.patch.b33ffc74d406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572121#discussion_r4281487708
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gridcraft/package.nix b/pkgs/by-name/gr/gridcraft/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +  # The gridcraft-mcp tests talk to a fake app over a loopback TCP socket.
> +  __darwinAllowLocalNetworking = true;
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    patchelf
> +    copyDesktopItems

add `desktopToDarwinBundle` for darwin
