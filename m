From: "coolGi69" <coolGi69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Sun, 09 Nov 2025 03:39:34 +0000
Message-ID: <459868.rc2507585230@nixpkgs.nixlore.dev>
In-Reply-To: <459868.patch.f26157ad48fc@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev> <459868.patch.f26157ad48fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#discussion_r2507585230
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
> +    license = {

Shouldn't this licence be included in the [`lib/licences.nix`](https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix) file incase other projects need it (ie, EyeTrackVR).
