From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] garage: enable on darwin, move to by-name
Date: Mon, 09 Nov 2026 17:51:49 +0000
Message-ID: <585360.rc4516039584@nixpkgs.nixlore.dev>
In-Reply-To: <585360.rc4512561071@nixpkgs.nixlore.dev>
References: <585360@nixpkgs.nixlore.dev> <585360.rc4512561071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585360#discussion_r4516039584
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/garage_2/package.nix b/pkgs/by-name/ga/garage_2/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +          --bash <($out/bin/garage completions bash) \
> +          --fish <($out/bin/garage completions fish) \
> +          --zsh <($out/bin/garage completions zsh)
> +      '';
> +
> +  passthru = {
> +    tests = nixosTests."garage_${lib.versions.major version}";
> +    updateScript = nix-update-script {

Still works for garage_2, disabled it for garage_1
