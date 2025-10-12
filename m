From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rode-central: init at 2.0.101-212
Date: Sun, 12 Oct 2025 08:20:18 +0000
Message-ID: <451229.rc2423401235@nixpkgs.nixlore.dev>
In-Reply-To: <451229.patch.090dc96c39f2@nixpkgs.nixlore.dev>
References: <451229@nixpkgs.nixlore.dev> <451229.patch.090dc96c39f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451229#discussion_r2423401235
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rode-central/package.nix b/pkgs/by-name/ro/rode-central/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  meta = {
> +    description = "Companion app for configuring compatible RØDE devices, unlocking advanced features, enabling or disabling functions and updating firmware";
> +    homepage = "https://rode.com/en-us/apps/rode-central";
> +    changelog = "https://rode.com/en-us/release-notes/rode-central";
> +    license = [ lib.licenses.unfree ];
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
> +    maintainers = with lib.maintainers; [ ethancedwards8 ];
> +    platforms = [ "aarch64-darwin" ];

Is the app universal?  You can find out by seeing if there's an option name Run with Rosetta.
