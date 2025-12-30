From: "govindsi" <govindsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morse_cli: init at 1.16.4
Date: Tue, 30 Dec 2025 10:35:19 +0000
Message-ID: <475017.rc2652714384@nixpkgs.nixlore.dev>
In-Reply-To: <475017.rc2651562098@nixpkgs.nixlore.dev>
References: <475017@nixpkgs.nixlore.dev> <475017.rc2651562098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475017#discussion_r2652714384
X-GitHub-Login: govindsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/morse_cli/package.nix b/pkgs/by-name/mo/morse_cli/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "MorseMicro cli";
> +    homepage = "https://github.com/MorseMicro";
> +    license = "GPL-2.0-or-later";
> +    maintainers = with maintainers; [ govindsi ];
> +    platforms = with lib.platforms; linux;

Fixed @ https://github.com/NixOS/nixpkgs/pull/475017/commits/21220524c94c9999ef332844cdb901fd39955d29.
