From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: decent-sampler: cannot find libexpat.so.1
Date: Tue, 23 Jun 2026 17:13:10 +0000
Message-ID: <534590.c4781663452@nixpkgs.nixlore.dev>
In-Reply-To: <534590@nixpkgs.nixlore.dev>
References: <534590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534590#issuecomment-4781663452
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

   This looks fixed on current `master`/`nixos-unstable` by #523476.

   I checked the current output: both VST plugin binaries now have a RUNPATH to `expat`, so
 `libexpat.so.1` should be found.

   The reported `26.05` commit (`a0374025a863...`) does not contain that fix. So if this
 should be fixed on 26.05 as well, #523476 would need to be backported.
