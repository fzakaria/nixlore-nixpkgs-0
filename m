From: "rachitvrma" <rachitvrma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feedo: init at 1.1.31
Date: Thu, 09 Apr 2026 19:38:18 +0000
Message-ID: <498901.rc3060237303@nixpkgs.nixlore.dev>
In-Reply-To: <498901.rc2943557267@nixpkgs.nixlore.dev>
References: <498901@nixpkgs.nixlore.dev> <498901.rc2943557267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498901#discussion_r3060237303
X-GitHub-Login: rachitvrma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feedo/package.nix b/pkgs/by-name/fe/feedo/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  meta = {
> +    description = "A terminal RSS Reader";
> +    homepage = "https://github.com/ricardodantas/feedo";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ rachitvrma ];

Thank you for the suggestions. This is my first PR in nixpkgs. And I apologize for replying after such a long time.
