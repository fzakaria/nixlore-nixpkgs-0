From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cocci-syntax: init at 0-unstable-2025-03-19
Date: Sun, 02 Aug 2026 19:41:45 +0000
Message-ID: <548508.rc3700127906@nixpkgs.nixlore.dev>
In-Reply-To: <548508.patch.fbe98eb95197@nixpkgs.nixlore.dev>
References: <548508@nixpkgs.nixlore.dev> <548508.patch.fbe98eb95197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548508#discussion_r3700127906
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -3538,6 +3538,20 @@ final: prev: {
> [...]
> +    src = fetchFromGitHub {
> +      owner = "ahf";
> +      repo = "cocci-syntax";
> +      rev = "7399561a3e4a08e0f1dfa5288e2ebf112482816c";
> +      hash = "sha256-Oah+00qd5MzTfNOi4daP3ibqtb6PflBaMzn0+QDqsj0=";
> +    };
> +    meta.homepage = "https://github.com/ahf/cocci-syntax/";
> +    meta.license = unfree;

Can you please add an overlay that sets license to `lib.licenses.vim`?

https://github.com/ahf/cocci-syntax/blob/master/syntax/cocci.vim#L5
