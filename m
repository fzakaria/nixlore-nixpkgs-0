From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs31: init
Date: Fri, 05 Jun 2026 18:04:40 +0000
Message-ID: <528448.rc3364500044@nixpkgs.nixlore.dev>
In-Reply-To: <528448.rc3363618386@nixpkgs.nixlore.dev>
References: <528448@nixpkgs.nixlore.dev> <528448.rc3363618386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448#discussion_r3364500044
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -105,6 +105,36 @@ let
>      };
>  in
>  {
> +  emacs31 = import ./make-emacs.nix (mkArgs {
> +    pname = "emacs";
> +    version = "31.0.90";

Yes, something like:

```nix
fetchgit {
  url = "https://https.git.savannah.gnu.org/git/emacs.git";
  rev = "...";
  hash = "...";
}
```
