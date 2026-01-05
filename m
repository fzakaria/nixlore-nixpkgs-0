From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbytes: init at 0.1.2
Date: Mon, 05 Jan 2026 21:17:07 +0000
Message-ID: <476902.rc2662830885@nixpkgs.nixlore.dev>
In-Reply-To: <476902.rc2659828282@nixpkgs.nixlore.dev>
References: <476902@nixpkgs.nixlore.dev> <476902.rc2659828282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476902#discussion_r2662830885
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbytes/package.nix b/pkgs/by-name/nb/nbytes/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "library of byte handling functions extracted from Node.js core";
> +    homepage = "https://github.com/nodejs/nbytes";
> +    changelog = "https://github.com/nodejs/nbytes/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ aduh95 ];

You're correct, I went out and read some more docs, and indeed it's much cleaner to set it as metadata. Let me update this PR
