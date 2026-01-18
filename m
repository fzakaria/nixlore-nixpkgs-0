From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selfci: init at 0-unstable-2026-01-17
Date: Sun, 18 Jan 2026 11:15:55 +0000
Message-ID: <481172.rc2702329740@nixpkgs.nixlore.dev>
In-Reply-To: <481172.patch.971ad07fe763@nixpkgs.nixlore.dev>
References: <481172@nixpkgs.nixlore.dev> <481172.patch.971ad07fe763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481172#discussion_r2702329740
X-GitHub-Login: doronbehar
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

This webpage is 404. Is there truly no GitHub mirror or some webpage that explains what's this application? I understand it is local-first, but it is a bit annoying there is no web-second :).
