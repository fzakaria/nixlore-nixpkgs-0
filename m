From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocq-core: update repo, build coq-core and coqide-server
Date: Mon, 06 Jul 2026 11:11:38 +0000
Message-ID: <537939.c4892113462@nixpkgs.nixlore.dev>
In-Reply-To: <537939@nixpkgs.nixlore.dev>
References: <537939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537939#issuecomment-4892113462
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, the `coq` derivation already provides `coqide-server` currently. Assuming that we do indeed want to provide this package via the `rocq-core` derivation instead (which is not making things closer to what is done in opam, but well), then you should remove `coqide-server` from the things that are built by `coq`. This would avoid the warning that you currently get for `CoLoR` (and maybe also all the compilation errors that you get?).
