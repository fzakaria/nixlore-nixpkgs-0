From: "Vortriz" <Vortriz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: packages precompile even after build stage when using `withPackages`
Date: Sat, 27 Sep 2025 05:32:45 +0000
Message-ID: <445298.c3341225072@nixpkgs.nixlore.dev>
In-Reply-To: <445298@nixpkgs.nixlore.dev>
References: <445298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445298#issuecomment-3341225072
X-GitHub-Login: Vortriz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm The setup is exactly the same as I described my original comment. The flake is the same. I ran `using Plots` in Julia REPL and it threw that error.

I ensured that `~/.julia` and `~/.local/share/julia` don't exist before running this.
