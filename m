From: "vunnyso" <vunnyso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opera: init at 121.0.5600.50
Date: Wed, 03 Sep 2025 12:55:41 +0000
Message-ID: <439788.rc2318891861@nixpkgs.nixlore.dev>
In-Reply-To: <439788.rc2318646810@nixpkgs.nixlore.dev>
References: <439788@nixpkgs.nixlore.dev> <439788.rc2318646810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439788#discussion_r2318891861
X-GitHub-Login: vunnyso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opera/package.nix b/pkgs/by-name/op/opera/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://www.opera.com";
> +    description = "Faster, safer and smarter web browser";
> +    platforms = [ "x86_64-linux" ];
> +    license = licenses.unfree;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    maintainers = with maintainers; [ vunnyso ];

Addressed.
