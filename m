From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Mon, 04 May 2026 21:00:14 +0000
Message-ID: <507754.rc3184487794@nixpkgs.nixlore.dev>
In-Reply-To: <507754.rc3183882824@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.rc3183882824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3184487794
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,270 @@
> [...]
> +
> +  buildInputs = [
> +    onnxruntime
> +    openssl
> +  ]
> +  ++ gstPlugins
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    webkitgtk_4_1

Can't test this right now. @totoroot I brought us to 6_0_0 which is the next bump. Will you let us know if it all works?
