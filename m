From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: adios2: build fails on aarch64-darwin
Date: Sun, 24 Aug 2025 19:36:34 +0000
Message-ID: <436510.c3218326901@nixpkgs.nixlore.dev>
In-Reply-To: <436510@nixpkgs.nixlore.dev>
References: <436510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436510#issuecomment-3218326901
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it’ll be because of that. But ideally if the wrappers are working correctly it wouldn’t happen, so the debug output from CMake that shows what GFortran output it’s unhappy about would help resolve this in the Nixpkgs toolchain.
