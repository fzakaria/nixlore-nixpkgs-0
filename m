From: "daneov" <daneov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Fri, 31 Jul 2026 12:49:05 +0000
Message-ID: <547493.rc3690521282@nixpkgs.nixlore.dev>
In-Reply-To: <547493@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3690521282
X-GitHub-Login: daneov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -8387,6 +8387,20 @@ final: prev: {
> [...]
>  
> +  kenjutu = buildVimPlugin {
> +    pname = "kenjutu";
> +    version = "0.2.4";
> +    src = fetchFromGitHub {
> +      owner = "Yuki-bun";
> +      repo = "kenjutu";
> +      tag = "kjn/v0.2.4";

Changed this to `rev` manually, to avoid surprises if the author ever decides to move the tag. Assuming that sticks on the next update?
