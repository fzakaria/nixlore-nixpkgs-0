From: "travisty-" <travisty-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raindrop: init at 5.7.9
Date: Sun, 02 Aug 2026 21:33:58 +0000
Message-ID: <548272.rc3700348954@nixpkgs.nixlore.dev>
In-Reply-To: <548272.rc3698994378@nixpkgs.nixlore.dev>
References: <548272@nixpkgs.nixlore.dev> <548272.rc3698994378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548272#discussion_r3700348954
X-GitHub-Login: travisty-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raindrop/package.nix b/pkgs/by-name/ra/raindrop/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +
> +  meta = {
> +    description = "All-in-one bookmark manager";
> +    homepage = "https://raindrop.io";
> +    changelog = "https://github.com/raindropio/desktop/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ travisty- ];
> +    mainProgram = pname;

Ah, understood. I've inlined `"raindrop"` everywhere that `pname` was being reused.
