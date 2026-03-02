From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noctalia-shell: 4.5.0 -> 4.6.7, noctalia-qs: init at 0.0.9
Date: Mon, 02 Mar 2026 15:44:37 +0000
Message-ID: <495434.rc2873164445@nixpkgs.nixlore.dev>
In-Reply-To: <495434.rc2871902252@nixpkgs.nixlore.dev>
References: <495434@nixpkgs.nixlore.dev> <495434.rc2871902252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495434#discussion_r2873164445
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-qs/package.nix b/pkgs/by-name/no/noctalia-qs/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  dontStrip = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/noctalia-dev/noctalia-qs";
> +    description = "Flexbile QtQuick based desktop shell toolkit";
> +    license = licenses.lgpl3Only;
> +    platforms = platforms.linux;
> +    mainProgram = "noctalia-qs";

Quickshell uses `quickshell` as it's `mainProgram` both in their upstream package and on nixpkgs, I'm not sure how `qs` differ from it, but perhaps we should just use `quickshell` to be sure.
