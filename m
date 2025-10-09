From: "sunworms" <sunworms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ice-ssb: init at 6.0.8
Date: Thu, 09 Oct 2025 19:26:27 +0000
Message-ID: <450392.rc2417758100@nixpkgs.nixlore.dev>
In-Reply-To: <450392.rc2417703445@nixpkgs.nixlore.dev>
References: <450392@nixpkgs.nixlore.dev> <450392.rc2417703445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450392#discussion_r2417758100
X-GitHub-Login: sunworms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/ice-ssb/package.nix b/pkgs/by-name/ic/ice-ssb/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +    mkdir -p $out/share
> +    cp -r -f ice-${version}/usr/share/* $out/share
> +
> +    wrapPythonProgramsIn $out/bin "$propagatedBuildInputs"
> +  '';
> +
> +  meta = with lib; {

done
