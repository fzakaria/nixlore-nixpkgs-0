From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lampghost: init at 0.3.1
Date: Tue, 16 Sep 2025 05:02:31 +0000
Message-ID: <439591.rc2350794666@nixpkgs.nixlore.dev>
In-Reply-To: <439591.patch.17a544d22035@nixpkgs.nixlore.dev>
References: <439591@nixpkgs.nixlore.dev> <439591.patch.17a544d22035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439591#discussion_r2350794666
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lampghost/package.nix b/pkgs/by-name/la/lampghost/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +    install -Dm0755 build/bin/${pname} $out/bin/${pname}
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = "${pname}";

These two parameters are not required
