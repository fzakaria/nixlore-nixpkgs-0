From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponysay: refactor; add ulysseszhan to maintainers
Date: Thu, 03 Dec 2026 17:12:02 +0000
Message-ID: <594908.rc4788447944@nixpkgs.nixlore.dev>
In-Reply-To: <594908.patch.b0bf748dd97a@nixpkgs.nixlore.dev>
References: <594908@nixpkgs.nixlore.dev> <594908.patch.b0bf748dd97a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594908#discussion_r4788447944
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/ponysay/package.nix b/pkgs/by-name/po/ponysay/package.nix
> @@ -4,50 +4,71 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
>    meta = {
>      description = "Cowsay reimplementation for ponies";
> -    homepage = "https://github.com/erkin/ponysay";
> -    license = lib.licenses.gpl3;
> -    maintainers = [ ];
> +    homepage = "https://erkin.party/ponysay/";

how can i verify this homepage?
