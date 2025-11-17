From: "coolGi69" <coolGi69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Mon, 17 Nov 2025 18:45:04 +0000
Message-ID: <459868.rc2535161907@nixpkgs.nixlore.dev>
In-Reply-To: <459868.rc2534398298@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev> <459868.rc2534398298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#discussion_r2535161907
X-GitHub-Login: coolGi69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baballonia/package.nix b/pkgs/by-name/ba/baballonia/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  '';
> +
> +  meta = {
> +    mainProgram = "baballonia";
> +    platforms = lib.platforms.linux;
> +    homepage = "https://github.com/Project-Babble/Baballonia";
> +    description = "Free and open source eye and face tracking for social VR";
> +    license = lib.licenses.babble1;

As I said in https://github.com/NixOS/nixpkgs/pull/459868#discussion_r2507585230, [EyeTrackVR](https://github.com/EyeTrackVR/EyeTrackVR) also makes use of this licence incase we ever wanna package that. I'm sure there are others (including stuff made by Project Babble as TosterUwU said).
