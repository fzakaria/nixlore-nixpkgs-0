From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] minimal-bootstrap: Add supporting packages for gcc-ng refactor
Date: Sat, 01 Aug 2026 17:17:16 +0000
Message-ID: <532616.c5152509073@nixpkgs.nixlore.dev>
In-Reply-To: <532616@nixpkgs.nixlore.dev>
References: <532616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532616#issuecomment-5152509073
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm... Technically this could be done in 0 rebuilds if we change the `disallowedInFinalStdenv` attribute in `pkgs/stdenv/linux/stage0.nix` to exclude the newly added packages. But that's kind of messy in terms of Git diffs, so I'm not sure if that would be better

Considering since these aren't supposed to be in stdenv, i think it might be reasonable to add them as disallowed but if the git diff would be messy, may be a change for the future instead.
