From: "komar007" <komar007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers: drop inactive committers
Date: Tue, 09 Dec 2025 23:01:13 +0000
Message-ID: <467259.rc2604640478@nixpkgs.nixlore.dev>
In-Reply-To: <467259.patch.29358c241752@nixpkgs.nixlore.dev>
References: <467259@nixpkgs.nixlore.dev> <467259.patch.29358c241752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467259#discussion_r2604640478
X-GitHub-Login: komar007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -21040,12 +21040,10 @@ final: prev: {
>      pname = "vim-snipmate";
>      version = "2025-05-14";
>      src = fetchFromGitHub {
> -      owner = "garbas";

Are you sure this was supposed to be removed? Does `fetchFromGitHub` work without owner?
