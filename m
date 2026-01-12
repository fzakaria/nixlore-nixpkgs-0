From: "offsetcyan" <offsetcyan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rye-lang: init at 0.0.96
Date: Mon, 12 Jan 2026 00:12:05 +0000
Message-ID: <479093.rc2680575859@nixpkgs.nixlore.dev>
In-Reply-To: <479093.rc2680451954@nixpkgs.nixlore.dev>
References: <479093@nixpkgs.nixlore.dev> <479093.rc2680451954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479093#discussion_r2680575859
X-GitHub-Login: offsetcyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/rye-lang/package.nix b/pkgs/by-name/ry/rye-lang/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Rye is a high-level, dynamic programming language inspired by Rebol, Factor, Linux shells, and Go.";
> +    homepage = "https://github.com/refaktor/rye";
> +    license = lib.licenses.bsd3;
> +    mainProgram = "rye";
> +    maintainers = [ ];

If it's really, really necessary I could volunteer but it's written in Go, I don't *really* know how to write or debug build issues with Go (I can wing it) so it might hinder more than help. But if you think that's fine, say and I don't mind being specifically maintainer.
