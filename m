From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selfci: init at 0-unstable-2026-01-17
Date: Sun, 18 Jan 2026 16:53:50 +0000
Message-ID: <481172.rc2702564731@nixpkgs.nixlore.dev>
In-Reply-To: <481172.rc2702329740@nixpkgs.nixlore.dev>
References: <481172@nixpkgs.nixlore.dev> <481172.rc2702329740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481172#discussion_r2702564731
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/selfci/package.nix b/pkgs/by-name/se/selfci/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    --prefix PATH : ${lib.makeBinPath [ git ]}
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Minimalistic local-first Unix-philosophy-abiding CI";
> +    homepage = "https://radicle.dpc.pw/z2tDzYbAXxTQEKTGFVwiJPajkbeDU.git";

Thanks for pointing that out. I put the wrong URL there. See the update.
