From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Sat, 09 May 2026 20:53:49 +0000
Message-ID: <513858.c4413649152@nixpkgs.nixlore.dev>
In-Reply-To: <513858@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#issuecomment-4413649152
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Hmm, stats look way too good to be true, and a test for nix-unit changed. Maybe `defaultHardeningFlags` invariant wasn't true after all?~~
Nevermind, the diff was similar on my commit from a week ago. Wow, -20% primops feels great.
