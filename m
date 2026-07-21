From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore-evolution: fix darwin build
Date: Tue, 21 Jul 2026 14:01:04 +0000
Message-ID: <538827.c5034977787@nixpkgs.nixlore.dev>
In-Reply-To: <538827@nixpkgs.nixlore.dev>
References: <538827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538827#issuecomment-5034977787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

  musescore-evolution> wrapping /nix/store/0z21pfwrr7jrxrfzyyi6gf9z29560701-musescore-evolution-3.7.0-unstable-2026-06-30/bin/mscore-evo -> /nix/store/0z21pfwrr7jrxrfzyyi6gf9z29560701-musescore-evolution-3.7.0-unstable-2026-06-30/Applications/mscore-evo.app/Contents/MacOS/mscore
  musescore-evolution> <stdin>:60:6: error: makeCWrapper: Unknown argument --prefix DYLD_LIBRARY_PATH : /nix/store/rb27zyy0rgs8nf9ldy33aa6fh63ci3ya-libjack2-1.9.22/lib
  musescore-evolution>    60 |     #error makeCWrapper: Unknown argument --prefix DYLD_LIBRARY_PATH : /nix/store/rb27zyy0rgs8nf9ldy33aa6fh63ci3ya-libjack2-1.9.22/lib
  musescore-evolution>       |      ^
  musescore-evolution> 1 error generated.

```
