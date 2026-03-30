From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jai-jail: init at 0.3
Date: Mon, 30 Mar 2026 07:17:08 +0000
Message-ID: <504873.rc3007987004@nixpkgs.nixlore.dev>
In-Reply-To: <504873.patch.8a642ae706d0@nixpkgs.nixlore.dev>
References: <504873@nixpkgs.nixlore.dev> <504873.patch.8a642ae706d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504873#discussion_r3007987004
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jai-jail/package.nix b/pkgs/by-name/ja/jai-jail/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    u! ${jaiUser} - "JAI sandbox untrusted user"
> +    EOF
> +  '';
> +
> +  meta = {
> +    description = "A lightweight jail for AI CLIs";
> +    homepage = "https://jai.scs.stanford.edu";
> +    changelog = "https://github.com/stanford-scs/jai/blob/master/README.md";

Consider adding a version instead of using the `changelog` on the master branch.

Eg. `changelog = "https://github.com/stanford-scs/jai/releases/tag/v${finalAttrs.version}";`
