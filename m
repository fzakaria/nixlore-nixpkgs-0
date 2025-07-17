From: "Vuks69" <Vuks69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: init at 0.2.13
Date: Thu, 17 Jul 2025 19:06:46 +0000
Message-ID: <425607.rc2214085046@nixpkgs.nixlore.dev>
In-Reply-To: <425607.rc2213970663@nixpkgs.nixlore.dev>
References: <425607@nixpkgs.nixlore.dev> <425607.rc2213970663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425607#discussion_r2214085046
X-GitHub-Login: Vuks69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiro/package.nix b/pkgs/by-name/ki/kiro/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  meta = {
> +    description = "The AI IDE for prototype to production built on VSCode";
> +    homepage = "https://kiro.dev";
> +    license = lib.licenses.unfree;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    maintainers = with lib.maintainers; [ ];
> +    platforms = [ "x86_64-linux" ];

Right now I'm unable to determine if Kiro uses the same tarball for both linux and darwin, because they have locked access to the actual download links behind a waitlist due to demand.

If anyone has a download link for MacOS and/or other architectures, please let me know what it looks like and whether it shares the build number/ID with the linux one.
