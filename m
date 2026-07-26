From: "gamebeaker" <gamebeaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyMediaManager: init at 5.3.2
Date: Sun, 26 Jul 2026 14:25:21 +0000
Message-ID: <543024.rc3652693985@nixpkgs.nixlore.dev>
In-Reply-To: <543024.rc3650488943@nixpkgs.nixlore.dev>
References: <543024@nixpkgs.nixlore.dev> <543024.rc3650488943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543024#discussion_r3652693985
X-GitHub-Login: gamebeaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinymediamanager/package.nix b/pkgs/by-name/ti/tinymediamanager/package.nix
> @@ -0,0 +1,202 @@
> [...]
> +  meta = with lib; {
> +    description = "A media management tool";
> +    homepage = "https://www.tinymediamanager.org/";
> +    changelog = "https://gitlab.com/tinyMediaManager/tinyMediaManager/-/releases/tinyMediaManager-${version}#changelog";
> +    # the java code is open source but the binary which invokes the java code is unfree
> +    # maven downloads this unfree binary
> +    # the creator said that in the future it could be possible that building from source no longer works when he integrates stronger drm
> +    # the creator allowed redistributing

Looks like i misunderstood it. Would we use the official build.tar.xz without changing the binary redistribution would be allowed. As we are building from source redistribution isn't allowed.
https://gitlab.com/tinyMediaManager/tinyMediaManager/-/work_items/3333

https://github.com/NixOS/nixpkgs/blob/a593ca3101f3536e23db8ce592483c5173369cd4/pkgs/by-name/ti/tinymediamanager/package.nix#L185-L194
