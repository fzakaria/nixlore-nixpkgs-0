From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boringssl: build shared library on non-static stdenv
Date: Fri, 13 Mar 2026 20:34:28 +0000
Message-ID: <499613.c4057845314@nixpkgs.nixlore.dev>
In-Reply-To: <499613@nixpkgs.nixlore.dev>
References: <499613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499613#issuecomment-4057845314
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mautrix-signal fails to build as boringssl is not part of the static library libsignal-ffi. I guess the solution there is to either also turn it into a dynamic library or make boringssl a propagatedBuildInput.

Edit: turning back to draft for now until I have found a solution
