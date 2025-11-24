From: "7karni" <7karni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: turbo-unwrapped
Date: Mon, 24 Nov 2025 19:07:06 +0000
Message-ID: <464302.c3572296377@nixpkgs.nixlore.dev>
In-Reply-To: <464302@nixpkgs.nixlore.dev>
References: <464302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464302#issuecomment-3572296377
X-GitHub-Login: 7karni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should be building v2.6.1 fine (upstream issue ref: https://github.com/vercel/turborepo/pull/10885)

package was updated to v2.6.1 last week https://github.com/NixOS/nixpkgs/commit/007bcfaeb20f3592e94dfff75e868e31170bb70f 

`nix-shell -p turbo-unwrapped -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixpkgs-unstable.tar.gz` fetches v2.6.1 and builds successfully on darwin aarch64 & linux x64 on my end

> this derivation will be built: /nix/store/fvr80qksfy2k45hsji74q50a6qg8h2hm-turbo-unwrapped-2.5.8.drv

perhaps an older tarball was used. try specifying the tarball with a commit hash in the URL?
