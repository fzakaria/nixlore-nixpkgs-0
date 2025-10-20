From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rakudo: 2025.06 -> 2025.12
Date: Mon, 20 Oct 2025 16:48:05 +0000
Message-ID: <453309.rc2445570444@nixpkgs.nixlore.dev>
In-Reply-To: <453309.patch.6f60da05c42a@nixpkgs.nixlore.dev>
References: <453309@nixpkgs.nixlore.dev> <453309.patch.6f60da05c42a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453309#discussion_r2445570444
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/rakudo/moarvm.nix b/pkgs/development/interpreters/rakudo/moarvm.nix
> @@ -1,39 +1,59 @@
> [...]
>  
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ zstd ];
> +
> +  patches = [
> +    (fetchpatch2 {
> +      name = "fix-format-specifiers.patch";
> +      url = "https://github.com/Prince213/MoarVM/commit/b937272f92c58278cca4c6188d91b0ee7a0027da.patch?full_index=1";

Hi there @Prince213!

Can you please describe the nature of this patch retrieved from your moarvm fork, and why it is neccecary? Also, should it perhaps be upstreamed?
