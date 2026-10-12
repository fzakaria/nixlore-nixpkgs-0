From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigtool: move to an updated nix-community fork
Date: Mon, 12 Oct 2026 23:57:14 +0000
Message-ID: <564939.c6134906347@nixpkgs.nixlore.dev>
In-Reply-To: <564939@nixpkgs.nixlore.dev>
References: <564939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564939#issuecomment-6134906347
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to say to keep the old one in case we want to take on additional dependencies later or switch to a better build process, but the Darwin stdenv bootstrap uses `sigtool` from the bootstrap tools for most of the build. The only time it gets rebuilt is for the final package set.

I did check `libplist`, and as long as Python support remains disabled in the bootstrap, it should be fine.
