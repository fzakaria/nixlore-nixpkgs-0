From: "attoknot" <attoknot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 25.09.4 -> 26.08, fix build
Date: Mon, 27 Jul 2026 04:24:22 +0000
Message-ID: <545869.rc3654391418@nixpkgs.nixlore.dev>
In-Reply-To: <545869.rc3654278697@nixpkgs.nixlore.dev>
References: <545869@nixpkgs.nixlore.dev> <545869.rc3654278697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545869#discussion_r3654391418
X-GitHub-Login: attoknot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix

Yeah, it is working! Looks like `wrapt` (transitive dep) is also no longer needed, so I removed it too.
