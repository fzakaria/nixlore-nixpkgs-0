From: "gromif" <gromif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: euphonica: album covers fail to load and are repeatedly cached
Date: Sun, 30 Aug 2026 15:42:13 +0000
Message-ID: <557510.c5469646084@nixpkgs.nixlore.dev>
In-Reply-To: <557510@nixpkgs.nixlore.dev>
References: <557510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557510#issuecomment-5469646084
X-GitHub-Login: gromif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this on a fresh/latest NixOS live iso as well, to rule out anything specific to my existing configuration.
The issue is reproducible there too. Euphonica reports the error for multiple different albums and repeatedly retries:
```
Unregistered image. Retrying...
Unregistered image. Retrying...
Unregistered image. Retrying...
Unregistered image. Retrying...
Unregistered image. Retrying...
Failed to read cover for album `ESC021` (URI `Epic/ESC021/`):
GlibError(Error { domain: gdk-pixbuf-error-quark, code: 3, message: "Unrecognized image file format" })
[src/utils.rs:304:17] e = Error {
    domain: gdk-pixbuf-error-quark,
    code: 3,
    message: "Unrecognized image file format",
}
```

All album covers in my library are simple, standard JPEG/JPG files so there is no unusual image format involved.
