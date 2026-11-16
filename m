From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix .dir-locals.el arbitrary code execution
Date: Mon, 16 Nov 2026 00:32:31 +0000
Message-ID: <587956.rc4580956475@nixpkgs.nixlore.dev>
In-Reply-To: <587956.rc4575174287@nixpkgs.nixlore.dev>
References: <587956@nixpkgs.nixlore.dev> <587956.rc4575174287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587956#discussion_r4580956475
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -126,6 +126,11 @@ in
>          url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=abc802ee2eb0b1663349ddf22a461f8e54a383fb";
>          hash = "sha256-ViRD4E27WDs7lLO6YPNroMo3Zq5/ASqMlmNtVI1V/Lo=";
>        })
> +      (fetchpatch {
> +        name = "fix-arbitrary-code-execution-in-dot-dir-locals-dot-el-handling.patch";
> +        url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=205ae0b0583dbfe09e258164adbc49e130645221";

There is a fix now: https://github.com/emacs-mirror/emacs/commit/5bf385dad6e5a2c2a9584252b99484cdbfeae66b
