From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-switch: 3.16.5 -> 3.20.0
Date: Sat, 22 Aug 2026 03:12:54 +0000
Message-ID: <555152.c5377556564@nixpkgs.nixlore.dev>
In-Reply-To: <555152@nixpkgs.nixlore.dev>
References: <555152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555152#issuecomment-5377556564
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two new upstream tests fail in the Nix sandbox due to assumptions about a traditional FHS environment (/bin/echo and the npm/node env-shebang setup).

Should we patch the tests to make them work in the Nix sandbox, or would skipping these two tests be preferable here? @imcvampire
