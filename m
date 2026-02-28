From: "fabiob" <fabiob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] mgccli: added
Date: Sat, 28 Feb 2026 22:31:38 +0000
Message-ID: <474912.rc2867973234@nixpkgs.nixlore.dev>
In-Reply-To: <474912.rc2867969954@nixpkgs.nixlore.dev>
References: <474912@nixpkgs.nixlore.dev> <474912.rc2867969954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474912#discussion_r2867973234
X-GitHub-Login: fabiob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mgccli/package.nix b/pkgs/by-name/mg/mgccli/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  postInstall = ''
> +    mv $out/bin/cli $out/bin/mgc
> +  '';
> +
> +  meta = with lib; {
> +    description = "Interact with Magalu Cloud (MGC) services through the command line";
> +    license = licenses.gpl3;

Just checked, it is GPLv3 Plus. Should I change it here?
