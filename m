From: "GeoffreyFrogeye" <GeoffreyFrogeye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zelbar: init at 1.2.0
Date: Mon, 12 Jan 2026 19:49:54 +0000
Message-ID: <472969.rc2683686054@nixpkgs.nixlore.dev>
In-Reply-To: <472969.rc2649336800@nixpkgs.nixlore.dev>
References: <472969@nixpkgs.nixlore.dev> <472969.rc2649336800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472969#discussion_r2683686054
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zelbar/package.nix b/pkgs/by-name/ze/zelbar/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  meta = with lib; {
> +    description = "Statusbar for wayland reading from stdin";
> +    homepage = "https://git.sr.ht/~novakane/zelbar";
> +    changelog = "https://git.sr.ht/~novakane/zelbar/refs";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ geoffreyfrogeye ];
> +    mainProgram = "zelbar";
> +    platforms = platforms.linux;

Thanks, applied. Next time I'll remember to check treewide changes that happened while I was writing a package 😅.
