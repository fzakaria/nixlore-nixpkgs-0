From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smithy-language-server: init at 0.9.0
Date: Tue, 02 Jun 2026 11:02:28 +0000
Message-ID: <523679.rc3340673390@nixpkgs.nixlore.dev>
In-Reply-To: <523679.rc3340646168@nixpkgs.nixlore.dev>
References: <523679@nixpkgs.nixlore.dev> <523679.rc3340646168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523679#discussion_r3340673390
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy-language-server/package.nix b/pkgs/by-name/sm/smithy-language-server/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "smithy-lang";
> +    repo = "smithy-language-server";
> +    rev = finalAttrs.version;

I am not very familiar with Java's build support, so this is the only thing I can recommend right now 😅
