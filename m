From: "MeRayORG" <MeRayORG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gtksourceview (meson build timeout)
Date: Tue, 24 Mar 2026 20:37:20 +0000
Message-ID: <469034.c4121202338@nixpkgs.nixlore.dev>
In-Reply-To: <469034@nixpkgs.nixlore.dev>
References: <469034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469034#issuecomment-4121202338
X-GitHub-Login: MeRayORG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding to this, I ran into this bug. It seems related.
From Nixpkgs at revision 5ae3b07d8d6527c42f17c876e404993199144b6a

```
26/26 test-language-specs               TIMEOUT        30.40s   killed by signal 15 SIGTERM
>>> MALLOC_PERTURB_=92 G_DEBUG=gc-friendly G_TEST_SRCDIR=/build/gtksourceview-5.18.0/testsuite MALLOC_CHECK_=2 GSETTINGS_BACKEN>
 ✀  
Listing only the last 22 lines from a long log.
# Start of tera tests
stderr:

Fontconfig error: No writable cache directories
        /homeless-shelter/.cache/fontconfig
        /var/cache/fontconfig

Fontconfig error: No writable cache directories
        /homeless-shelter/.cache/fontconfig
        /var/cache/fontconfig

Fontconfig error: No writable cache directories
        /homeless-shelter/.cache/fontconfig
        /var/cache/fontconfig

Fontconfig error: No writable cache directories
        /homeless-shelter/.cache/fontconfig
        /var/cache/fontconfig

Fontconfig error: No writable cache directories
        /homeless-shelter/.cache/fontconfig
        /var/cache/fontconfig

Summary of Failures:

26/26 test-language-specs       TIMEOUT        30.40s   killed by signal 15 SIGTERM

Ok:                25  
Fail:              0   
Timeout:           1
```
