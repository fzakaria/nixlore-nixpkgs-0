From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Sat, 22 Aug 2026 02:34:11 +0000
Message-ID: <513864.c5377395393@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#issuecomment-5377395393
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closure sizes are actually not significantly different, so I'd say we should have one package flavor.

```
   Attribute                       Closure size
  ━━━━━━━━━━━━━  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
   pdfium         126.6 MiB (132,778,128 bytes)
  ─────────────  ───────────────────────────────
   pdfium-v8      162.5 MiB (170,443,752 bytes)
  ─────────────  ───────────────────────────────
   pdfium-full    165.5 MiB (173,492,088 bytes)
```

And I guess it's fair to stick to regular flavor and add v8/xfa if we have a consumer in tree instead of proactively.

I will trim the package.
