From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dia
Date: Mon, 03 Nov 2025 17:27:50 +0000
Message-ID: <457403.c3481697419@nixpkgs.nixlore.dev>
In-Reply-To: <457403@nixpkgs.nixlore.dev>
References: <457403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457403#issuecomment-3481697419
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think upstream has the required fixes already, see e.g. https://gitlab.gnome.org/GNOME/dia/-/commit/22534d16c317ee11714ef7221f9b635df233be9b.

I tried building the latest dia development version, but I've so far failed to get past this point:

```
Run-time dependency xpm-pixbuf found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency xpm-pixbuf
ERROR: Subproject xpm-pixbuf is buildable: NO
```
