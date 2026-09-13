From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cleanuparr: init at 2.10.12
Date: Sun, 13 Sep 2026 13:21:21 +0000
Message-ID: <561246.rc3999728740@nixpkgs.nixlore.dev>
In-Reply-To: <561246.rc3999459791@nixpkgs.nixlore.dev>
References: <561246@nixpkgs.nixlore.dev> <561246.rc3999459791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561246#discussion_r3999728740
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cleanuparr/package.nix b/pkgs/by-name/cl/cleanuparr/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  meta = {
> +    description = "Advanced download manager for the Servarr ecosystem";
> +    homepage = "https://github.com/Cleanuparr/Cleanuparr";
> +    changelog = "https://github.com/Cleanuparr/Cleanuparr/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ mistyttm ];
> +    mainProgram = "cleanuparr";

oop, yes, my mistake, it is a capital. I think I was thinking of another PR I have open where I manually lowercase it lol
