From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscoq -> 2.3.0 & add vsrocq extension
Date: Fri, 14 Nov 2025 10:25:15 +0000
Message-ID: <460186.rc2526937535@nixpkgs.nixlore.dev>
In-Reply-To: <460186.rc2517751056@nixpkgs.nixlore.dev>
References: <460186@nixpkgs.nixlore.dev> <460186.rc2517751056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460186#discussion_r2526937535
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

Squashing the two commits changing this file is better IMO.
