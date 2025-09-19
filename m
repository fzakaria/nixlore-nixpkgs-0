From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] coq-lsp: init at 0.2.3+8.17
Date: Fri, 19 Sep 2025 09:31:33 +0000
Message-ID: <444262.rc2362314331@nixpkgs.nixlore.dev>
In-Reply-To: <444262.rc2362289486@nixpkgs.nixlore.dev>
References: <444262@nixpkgs.nixlore.dev> <444262.rc2362289486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444262#discussion_r2362314331
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coq-lsp/package.nix b/pkgs/by-name/co/coq-lsp/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "coq-lsp";
> +  version = "0.2.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "ejgallego";
> +    repo = "coq-lsp";
> +    rev = "0.2.3+8.20";

Oh huh, that came out 3 days ago after I'd already done this... I'll probably want to package for 8.20, and then 9.0 and possibly 9.1, since Nixpkgs includes a range of versions.
