From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create package.nix for base24-schemes
Date: Thu, 25 Sep 2025 07:09:44 +0000
Message-ID: <445942.rc2377979821@nixpkgs.nixlore.dev>
In-Reply-To: <445942.patch.74c87429eecb@nixpkgs.nixlore.dev>
References: <445942@nixpkgs.nixlore.dev> <445942.patch.74c87429eecb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445942#discussion_r2377979821
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/base24-schemes/package.nix b/pkgs/by-name/ba/base24-schemes/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "";
> +    homepage = "";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ fe2-Nyxar ];

same here: `lib.maintainers` doesn't populate automagically, you need to add an entry
