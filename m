From: "gigamonster256" <gigamonster256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: init at 1.1.41
Date: Tue, 20 Jan 2026 17:53:45 +0000
Message-ID: <479132.rc2709460753@nixpkgs.nixlore.dev>
In-Reply-To: <479132.patch.b962807d0c2a@nixpkgs.nixlore.dev>
References: <479132@nixpkgs.nixlore.dev> <479132.patch.b962807d0c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479132#discussion_r2709460753
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  meta = with lib; {
> +    description = "OpenCode Desktop App";
> +    homepage = "https://opencode.ai";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [
> +      xiaoxiangmoe
> +    ];
> +    mainProgram = "opencode-desktop";

mainProgram is currently OpenCode

see https://github.com/anomalyco/opencode/issues/9273 for possibly renaming the binary to avoid case insensitive collisions
