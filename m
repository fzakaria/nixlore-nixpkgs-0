From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ultimate-doom-builder: init at 0-unstable-2026-02-01
Date: Wed, 18 Feb 2026 14:45:01 +0000
Message-ID: <487610.c3921236405@nixpkgs.nixlore.dev>
In-Reply-To: <487610@nixpkgs.nixlore.dev>
References: <487610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487610#issuecomment-3921236405
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 
  1. now using sed for pattern matching (appropriate for multiline XML) via postpatch 
  2. replacing g++ with $CXX
  3. added for native library patching via autoPatchelfHook and kept minimal wrapper for GTK (Mono loads it dynamically) with GTK wrapper                             
  4. changed $src/flatpak/... to flatpak/... for icon path
