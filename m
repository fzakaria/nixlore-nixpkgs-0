From: "slotThe" <slotThe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goal: init at 1.7.0
Date: Fri, 19 Jun 2026 16:40:51 +0000
Message-ID: <510789.rc3443677692@nixpkgs.nixlore.dev>
In-Reply-To: <510789.rc3443529122@nixpkgs.nixlore.dev>
References: <510789@nixpkgs.nixlore.dev> <510789.rc3443529122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510789#discussion_r3443677692
X-GitHub-Login: slotThe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goal/package.nix b/pkgs/by-name/go/goal/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Embeddable array programming language";
> +    homepage = "https://codeberg.org/anaseto/goal";
> +    changelog = "https://codeberg.org/anaseto/goal/src/branch/master/CHANGES.md";

Fixed, thanks!
