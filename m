From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Thu, 22 Oct 2026 12:06:18 +0000
Message-ID: <577286.rc4348090505@nixpkgs.nixlore.dev>
In-Reply-To: <577286.patch.7822357a7b23@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev> <577286.patch.7822357a7b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#discussion_r4348090505
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sable-unwrapped/package.nix b/pkgs/by-name/sa/sable-unwrapped/package.nix
> @@ -1,52 +1,78 @@
> [...]
>  
>    pnpmDeps = fetchPnpmDeps {
>      inherit (finalAttrs) pname version src;
>      inherit pnpm;
> -    fetcherVersion = 3;
> -    hash = "sha256-sI0tE73l+yKS8186tUHrNAJmGD26XEe7828ohvvc+1o=";
> +    fetcherVersion = 4;
> +    hash = "sha256-1gMVri75frpV4viEJjZfE8d9IK49K6paeYCL9so+UXI=";

I get a hash mismatch here, for me it's `sha256-f2DZ2RdqBhsXydil0BRN2axo1ncXMvG8E+KN79qexp8=`
