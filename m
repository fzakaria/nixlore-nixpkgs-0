From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.dream-html: 3.11.1 -> 3.11.2
Date: Sat, 13 Dec 2025 15:32:34 +0000
Message-ID: <468160.rc2616370955@nixpkgs.nixlore.dev>
In-Reply-To: <468160.rc2594617020@nixpkgs.nixlore.dev>
References: <468160@nixpkgs.nixlore.dev> <468160.rc2594617020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468160#discussion_r2616370955
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dream-html/default.nix b/pkgs/development/ocaml-modules/dream-html/default.nix
> @@ -23,6 +23,5 @@ buildDunePackage {
>      description = "Write HTML directly in your OCaml source files with editor support";
>      license = lib.licenses.gpl3;
>      maintainers = [ lib.maintainers.naora ];
> -    broken = lib.versionAtLeast ppxlib.version "0.36";

Aha, thanks for the explanation: I missed that because I just use `pkgs.ocamlPackages`. I'll leave an approval on #470234 in case it helps. I see that the package's opam file has an incorrect ocaml version dependency — to understand better, if that opam file were correct, would `minimalOcamlVersion` still be necessary/advisable?

(Pinged the maintainer to suggest updating the opam file here: https://github.com/yawaramin/dream-html/issues/47#issuecomment-3649544387)
