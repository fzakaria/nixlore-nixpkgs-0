From: "notaclementine" <notaclementine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kino-tui: init at 0.7.1
Date: Fri, 06 Nov 2026 07:34:57 +0000
Message-ID: <583870.rc4490092637@nixpkgs.nixlore.dev>
In-Reply-To: <583870.rc4489842785@nixpkgs.nixlore.dev>
References: <583870@nixpkgs.nixlore.dev> <583870.rc4489842785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583870#discussion_r4490092637
X-GitHub-Login: notaclementine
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

ah yeah i totally forgot about that
