From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xss-lock
Date: Thu, 09 Oct 2025 13:18:40 +0000
Message-ID: <450274.c3385839612@nixpkgs.nixlore.dev>
In-Reply-To: <450274@nixpkgs.nixlore.dev>
References: <450274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450274#issuecomment-3385839612
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed by #449882
You can test it with `nix run github:kylosus/nixpkgs/xss-lock-cmake#xss-lock -- --help`
