From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magpie: init at 0.1.1290
Date: Mon, 19 Oct 2026 11:13:32 +0000
Message-ID: <575839.rc4313146827@nixpkgs.nixlore.dev>
In-Reply-To: <575839.patch.6010c68c6ffe@nixpkgs.nixlore.dev>
References: <575839@nixpkgs.nixlore.dev> <575839.patch.6010c68c6ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575839#discussion_r4313146827
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magpie/package.nix b/pkgs/by-name/ma/magpie/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Local gateway that picks the model for each AI coding agent";
> +    homepage = "https://usemagpie.ai/";
> +    changelog = "https://github.com/yetone/magpie/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    mainProgram = "magpie";

Could also set mainDarwinApp here?
