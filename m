From: "different-name" <different-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oscgoesbrrr: init at 1.42.0
Date: Fri, 13 Mar 2026 00:58:47 +0000
Message-ID: <447061.c4051452233@nixpkgs.nixlore.dev>
In-Reply-To: <447061@nixpkgs.nixlore.dev>
References: <447061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447061#issuecomment-4051452233
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheButlah, OscGoesBrrr has been through a rewrite, which means you'll sadly need to redo this. Looks like they are using pnpm, so you'll need to use `stdenv.mkDerivation` with `fetchPnpmDeps`. See https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm

Happy to review this once updated
