From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 20:05:33 +0000
Message-ID: <568020.rc4137790722@nixpkgs.nixlore.dev>
In-Reply-To: <568020.rc4137320567@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.rc4137320567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4137790722
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    EOF
> +  '';
> +
> +  meta = {
> +    inherit (macaulay2.meta) maintainers platforms;
> +    description = "Syntax highlighting and key mappings to send code to a running Macaulay2 session.";
> +    homepage = "https://github.com/Macaulay2/M2/tree/stable/M2/Macaulay2/editors/vim";
> +    license = lib.licenses.publicDomain;

Looking at it again, I actually think `lib.licenses.OR` with `gpl2Plus` and `publicDomain` is probably better since all the code in the root repo is stated to be GPLv2+.
