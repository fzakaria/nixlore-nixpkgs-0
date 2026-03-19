From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gnome: 49.4 -> 50.0
Date: Thu, 19 Mar 2026 12:06:56 +0000
Message-ID: <501286.c4089666774@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286#issuecomment-4089666774
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:melting_face:  I would say gnome-session & gdm update will (still) be non-trivial this cycle, I made at least https://github.com/bobby285271/nixpkgs/commit/d0c729475913e40f288b44653e64a0709294e9bb https://github.com/bobby285271/nixpkgs/commit/39c027228664c964233e168d83b9a39f84edeb93 https://github.com/bobby285271/nixpkgs/commit/dcc3691d919cb07ed8da721998dc2f0b1887e56c https://github.com/bobby285271/nixpkgs/commit/21747bbc99d9faeb387dd9fb3d4275ea99099c30 https://github.com/bobby285271/nixpkgs/commit/5b17c92a4711982e0010ead10f5f6920802adfa0 https://github.com/bobby285271/nixpkgs/commit/b6bc9d3d63a43e146a722544af68c9a702b2c52f when I tried updating gdm to 50.beta and still `nixosTests.gnome` stuck.

I think `@jtojnar` will start the 50 PR when they finish their traveling.
