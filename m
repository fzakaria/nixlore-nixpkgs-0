From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlesnitch: init at 1.0.0.1
Date: Thu, 09 Apr 2026 02:39:40 +0000
Message-ID: <508136.rc3055194728@nixpkgs.nixlore.dev>
In-Reply-To: <508136.patch.56763775ef27@nixpkgs.nixlore.dev>
References: <508136@nixpkgs.nixlore.dev> <508136.patch.56763775ef27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508136#discussion_r3055194728
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/littlesnitch/package.nix b/pkgs/by-name/li/littlesnitch/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Application firewall";
> +    homepage = "https://obdev.at/products/littlesnitch-linux/index.html";
> +    changelog = "https://obdev.at/products/littlesnitch-linux/download.html";
> +    license = lib.licenses.obdevProprietaryFreeware;

Technically this is a bit overkill as only the daemon is under this license, but until/if we build the rest of the components from source, this is definitely easiest/safest.
