From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] lib.modules: yet another batch of performance improvements
Date: Sun, 15 Nov 2026 18:35:06 +0000
Message-ID: <586292.rc4579657143@nixpkgs.nixlore.dev>
In-Reply-To: <586292.rc4578285815@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev> <586292.rc4578285815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292#discussion_r4579657143
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -643,6 +683,32 @@ let
> [...]
> +
> +    : 2\. Function argument
> +
> +    `file`
> +
> +    : 3\. Function argument
> +  */
> +  unifyModuleSyntax' =

No it doesn't - it's defined in a `let` binding, but inaccessible outside of the file.
https://github.com/user-attachments/assets/b4e46821-c758-4e65-918b-1d1515f53211
