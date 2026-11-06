From: "QF0xB" <QF0xB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kino-tui: init at 0.7.1
Date: Fri, 06 Nov 2026 06:56:25 +0000
Message-ID: <583870.rc4489842785@nixpkgs.nixlore.dev>
In-Reply-To: <583870.patch.34d82d9b9316@nixpkgs.nixlore.dev>
References: <583870@nixpkgs.nixlore.dev> <583870.patch.34d82d9b9316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583870#discussion_r4489842785
X-GitHub-Login: QF0xB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kino-tui/package.nix b/pkgs/by-name/ki/kino-tui/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  meta = {
> +    description = "Terminal client for browsing and playing Plex or Jellyfin media";
> +    homepage = "https://github.com/mmcdole/kino";
> +    changelog = "https://github.com/mmcdole/kino/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    mainProgram = "kino";
> +    maintainers = with lib.maintainers; [
> +      eConnah

Was this your older github account? You should rename your entry in the maintainer-list.
