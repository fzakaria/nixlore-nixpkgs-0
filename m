From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscoq -> 2.3.0 & add vsrocq extension
Date: Wed, 12 Nov 2025 10:24:40 +0000
Message-ID: <460186.rc2517751056@nixpkgs.nixlore.dev>
In-Reply-To: <460186.patch.d03b7559109c@nixpkgs.nixlore.dev>
References: <460186@nixpkgs.nixlore.dev> <460186.patch.d03b7559109c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460186#discussion_r2517751056
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/vscoq-language-server/default.nix b/pkgs/development/coq-modules/vscoq-language-server/default.nix
> @@ -16,6 +16,7 @@ let
>      in
>      with lib.versions;
>      lib.switch coq.coq-version [
> +      (case (range "8.18" "9.1") "2.3.0")

Any reason not to package directly version 2.3.3? It seems that this is the one who officially supports Rocq 9.1, and it has some bug fixes.
