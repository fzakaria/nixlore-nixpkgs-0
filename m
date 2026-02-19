From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ansible-language-server: init at 1.2.4
Date: Thu, 19 Feb 2026 21:32:12 +0000
Message-ID: <491443.rc2830268786@nixpkgs.nixlore.dev>
In-Reply-To: <491443.patch.42d38666ca8e@nixpkgs.nixlore.dev>
References: <491443@nixpkgs.nixlore.dev> <491443.patch.42d38666ca8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491443#discussion_r2830268786
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/ansible-language-server/default.nix b/pkgs/development/tools/language-servers/ansible-language-server/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  nodejs,
> +  makeWrapper,
> +  python3,
> +  writableTmpDirAsHomeHook,
> +}:
> +
> +let
> +  yarn-berry = yarn-berry_4;

Is there any reason for this `let...in` block instead of just defining everything inside `stdenv.mkDerivation`, now that it's much simpler?
