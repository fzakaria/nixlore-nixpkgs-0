From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Mon, 19 Oct 2026 12:59:26 +0000
Message-ID: <564752.rc4314093004@nixpkgs.nixlore.dev>
In-Reply-To: <564752.patch.45948dab847e@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.patch.45948dab847e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4314093004
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libdrop/package.nix b/pkgs/by-name/li/libdrop/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Native fileshare library used by NordVPN's meshnet feature";
> +    homepage = "https://github.com/NordSecurity/libdrop";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ novalkun ];

add me here.
