From: "mathjiajia" <mathjiajia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: install Darwin resources into Contents/Resources
Date: Tue, 20 Oct 2026 01:14:59 +0000
Message-ID: <566097.c6281011542@nixpkgs.nixlore.dev>
In-Reply-To: <566097@nixpkgs.nixlore.dev>
References: <566097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566097#issuecomment-6281011542
X-GitHub-Login: mathjiajia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed working on macOS 27.0.1 (Apple Silicon / `aarch64-darwin`) with Sioyek `2.0.0-unstable-2026-09-24`.

I reproduced the blank PDF window with the current package, then tested the same resource-path correction through a local package override. PDFs render correctly and page navigation works. Both the package and the full nix-darwin configuration build successfully. Qt wrapping remained enabled.

Thanks for the fix!
