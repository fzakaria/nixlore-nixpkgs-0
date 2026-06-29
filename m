From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: load the early-default library after early-init.el
Date: Mon, 29 Jun 2026 07:03:03 +0000
Message-ID: <536492.rc3489846602@nixpkgs.nixlore.dev>
In-Reply-To: <536492.patch.48dfaae2acc6@nixpkgs.nixlore.dev>
References: <536492@nixpkgs.nixlore.dev> <536492.patch.48dfaae2acc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536492#discussion_r3489846602
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/load-the-early-default-library-after-early-init.el.patch b/pkgs/applications/editors/emacs/load-the-early-default-library-after-early-init.el.patch
> @@ -0,0 +1,140 @@
> [...]
> +@@ -101,6 +101,12 @@ startup message unless he personally acts to inhibit it."
> +   :type '(choice (const :tag "Don't inhibit")
> + 		 (string :tag "Enter your user name, to inhibit")))
> +
> ++(defcustom inhibit-early-default-init nil
> ++  "Non-nil inhibits loading the `early-default' library.
> ++
> ++This behivor is Nixpkgs-specific."

```suggestion
+This behavior is Nixpkgs-specific."
```
Small typo.
