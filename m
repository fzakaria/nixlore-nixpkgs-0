From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leaves: init at 0.2.0
Date: Thu, 06 Aug 2026 11:37:33 +0000
Message-ID: <549668.rc3728431371@nixpkgs.nixlore.dev>
In-Reply-To: <549668.rc3728362572@nixpkgs.nixlore.dev>
References: <549668@nixpkgs.nixlore.dev> <549668.rc3728362572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549668#discussion_r3728431371
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leaves/package.nix b/pkgs/by-name/le/leaves/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +      It shows files and directories in a hierarchy of nested rectangles.
> +      The area of a rectangle is proportional to its size.
> +      A 200 MB file will have twice the size as a sibling with 100 MB.
> +      The parent directory will have about 3 times the area of the smaller file.
> +    '';
> +    homepage = "https://github.com/patonw/leaves";
> +    downloadPage = "https://github.com/patonw/leaves/releases#release-v${finalAttrs.version}";
> +    changelog = "https://github.com/patonw/leaves/releases#release-v${finalAttrs.version}";

No objection, done 👍
