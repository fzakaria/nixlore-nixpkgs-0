From: "Kumpelinus" <Kumpelinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moribito: init at 0.2.6
Date: Mon, 15 Sep 2025 17:34:04 +0000
Message-ID: <443173.rc2349674687@nixpkgs.nixlore.dev>
In-Reply-To: <443173.rc2349317446@nixpkgs.nixlore.dev>
References: <443173@nixpkgs.nixlore.dev> <443173.rc2349317446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443173#discussion_r2349674687
X-GitHub-Login: Kumpelinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moribito/package.nix b/pkgs/by-name/mo/moribito/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  meta = {
> +    description = "Terminal LDAP explorer";
> +    homepage = "https://github.com/ericschmar/moribito";
> +    changelog = "https://github.com/ericschmar/moribito/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ kumpelinus ];
> +    mainProgram = "moribito";
> +    platforms = lib.platforms.linux;

Alright. I was under the impression that I should only include the platforms that I tested it on. Thank you for the info.
