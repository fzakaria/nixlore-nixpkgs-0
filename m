From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiscamera: migrate to pcre2
Date: Mon, 29 Jun 2026 06:29:28 +0000
Message-ID: <532594.r4589393864@nixpkgs.nixlore.dev>
In-Reply-To: <532594@nixpkgs.nixlore.dev>
References: <532594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532594#pullrequestreview-4589393864
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Yeah i think pcre can just be removed. I can't actually test the build output, but i compared the version with pcre against the version without pcre using `diffoscope`, and (excluding changed nix store paths) the compile output is the exact same. No references to pcre are made, not in the original code and not in the compile output. So removing the dependency is preferable.
