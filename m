From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: quartus-prime-lite
Date: Tue, 06 Oct 2026 12:28:35 +0000
Message-ID: <569588.c6016235349@nixpkgs.nixlore.dev>
In-Reply-To: <569588@nixpkgs.nixlore.dev>
References: <569588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569588#issuecomment-6016235349
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if you change the user agent to `Alterabot/1.0` the downloads will work again [tangled.org/moppu.dev/moppkgs/blob/main/pkgs/quartus/quartus-unwrapped.nix#L56](https://tangled.org/moppu.dev/moppkgs/blob/main/pkgs/quartus/quartus-unwrapped.nix#L56)

Hmm very nice! Would you like to open a PR for that? I also noticed you have other machinery for non-'prime-lite' variants of Quartus. Maybe we can contribute such expressions to Nixpkgs too?
