From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-cli: init at 1.0.15433482
Date: Tue, 26 May 2026 05:41:44 +0000
Message-ID: <523302.rc3301467596@nixpkgs.nixlore.dev>
In-Reply-To: <523302.patch.701440c69b51@nixpkgs.nixlore.dev>
References: <523302@nixpkgs.nixlore.dev> <523302.patch.701440c69b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523302#discussion_r3301467596
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/android-cli/package.nix b/pkgs/by-name/an/android-cli/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  versionCheckKeepEnvironment = [ "HOME" ];
> +
> +  meta = with lib; {
> +    description = "Android Command-Line Tool (CLI) by Google";
> +    homepage = "https://developer.android.com/tools/agents/android-cli";
> +    license = licenses.unfree;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    maintainers = with maintainers; [ kirillrdy ];

Feel free to add `teams = with teams; [ android ];` to this
