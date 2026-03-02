From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/installFonts: init hook docs in manual
Date: Mon, 02 Mar 2026 23:15:02 +0000
Message-ID: <495663.rc2875173947@nixpkgs.nixlore.dev>
In-Reply-To: <495663.patch.cc5058278b7f@nixpkgs.nixlore.dev>
References: <495663@nixpkgs.nixlore.dev> <495663.patch.cc5058278b7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495663#discussion_r2875173947
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/installFonts.section.md b/doc/hooks/installFonts.section.md
> @@ -0,0 +1,14 @@
> [...]
> +Additionally, it exposes the `installFont` function that can be used from your `postInstall`
> +hook, to install additional formats:
> +
> +## `installFont` {#installfonts-installfont}
> +
> +The `installFont` function
> +
> +The `installFont` function takes two arguments, a file extension to move (*without* a preceding dot), and the install location.

```suggestion
The `installFont` function takes two arguments, a file extension to move (*without* a preceding dot), and the install location.
```
