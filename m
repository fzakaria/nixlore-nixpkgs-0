From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libblake3: fix cygwin build
Date: Sat, 06 Dec 2025 00:27:52 +0000
Message-ID: <468273.c3619047815@nixpkgs.nixlore.dev>
In-Reply-To: <468273@nixpkgs.nixlore.dev>
References: <468273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468273#issuecomment-3619047815
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like an unusual thing to do with `meta.broken`, but the alternative was `useTBB ? !stdenv.hostPlatform.isCygwin` in the package that isn't actually broken.

I can put it back if that's prefered.
