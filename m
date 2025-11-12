From: "jstrattonsmith" <jstrattonsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscoq -> 2.3.0 & add vsrocq extension
Date: Wed, 12 Nov 2025 15:14:56 +0000
Message-ID: <460186.rc2518712567@nixpkgs.nixlore.dev>
In-Reply-To: <460186.rc2517751056@nixpkgs.nixlore.dev>
References: <460186@nixpkgs.nixlore.dev> <460186.rc2517751056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460186#discussion_r2518712567
X-GitHub-Login: jstrattonsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/vscoq-language-server/default.nix b/pkgs/development/coq-modules/vscoq-language-server/default.nix
> @@ -16,6 +16,7 @@ let
>      in
>      with lib.versions;
>      lib.switch coq.coq-version [
> +      (case (range "8.18" "9.1") "2.3.0")

done. Should I squash the relevant commits together or leave them as is?
