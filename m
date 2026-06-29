From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] minimal-bootstrap: Add supporting packages for gcc-ng refactor
Date: Mon, 29 Jun 2026 18:14:48 +0000
Message-ID: <532616.c4835621327@nixpkgs.nixlore.dev>
In-Reply-To: <532616@nixpkgs.nixlore.dev>
References: <532616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532616#issuecomment-4835621327
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... Technically this could be done in 0 rebuilds if we change the `disallowedInFinalStdenv` attribute in `pkgs/stdenv/linux/stage0.nix` to exclude the newly added packages. But that's kind of messy in terms of Git diffs, so I'm not sure if that would be better
