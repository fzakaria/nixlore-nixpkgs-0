From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 4.0.12 -> 4.0.21; binaryen: 124 -> 125
Date: Sat, 06 Dec 2025 00:52:59 +0000
Message-ID: <467871.c3619085165@nixpkgs.nixlore.dev>
In-Reply-To: <467871@nixpkgs.nixlore.dev>
References: <467871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467871#issuecomment-3619085165
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

teleport and rerun both build on mac -- so it doesn't look like the emscripten/binaryen bumps actually are causing breakage there. tuliprox is currently broken on hydra, and faust is always broken on nixpkgs-review for this (see https://github.com/NixOS/nixpkgs/pull/380263), though it's good on hydra, so this looks all clear to me.
