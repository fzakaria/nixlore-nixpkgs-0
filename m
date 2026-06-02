From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Tue, 02 Jun 2026 08:44:42 +0000
Message-ID: <513864.rc3339857307@nixpkgs.nixlore.dev>
In-Reply-To: <513864.rc3293611307@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev> <513864.rc3293611307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#discussion_r3339857307
X-GitHub-Login: mara004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfium/package.nix b/pkgs/by-name/pd/pdfium/package.nix
> @@ -0,0 +1,707 @@
> [...]
> +  gnFlags = [
> +    # Build a release-style shared library rather than GN's default
> +    # unofficial debug configuration.
> +    "is_debug=false"
> +
> +    # Pick the Chromium toolchain that matches the host platform.
> +    "custom_toolchain=\"${chromiumToolchain}\""
> +    "host_toolchain=\"${chromiumHostToolchain}\""

Oh, right, I see. Nevermind then.
