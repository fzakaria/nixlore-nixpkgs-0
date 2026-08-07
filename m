From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: migrate to by-name, use finalAttrs, strictDeps, and structuredAttrs
Date: Fri, 07 Aug 2026 19:28:25 +0000
Message-ID: <531445.r4885970677@nixpkgs.nixlore.dev>
In-Reply-To: <531445@nixpkgs.nixlore.dev>
References: <531445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531445#pullrequestreview-4885970677
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Doesn't work:
```
Fontconfig error: Cannot load default config file: File not found
Nyxt version 3.12.0
<INFO> [19:28:07] Source location: #P"/nix/store/ghz2pdh2jkmybci2s30vahn0gk7asdkv-nyxt-3.12.0/share/nyxt/"
<WARN> [19:28:07] Warning: Error on GI-GTK thread: Typelib file for namespace 'Gtk', version '3.0' not found
;
; compilation unit aborted
;   caught 1 fatal ERROR condition
```
