From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: use sdl3 directly; fix Darwin build
Date: Tue, 31 Mar 2026 22:24:43 +0000
Message-ID: <495586.c4165977306@nixpkgs.nixlore.dev>
In-Reply-To: <495586@nixpkgs.nixlore.dev>
References: <495586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495586#issuecomment-4165977306
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. Trying to track down what might be going on with that build failure you're getting. [It seemed to build okay on OfBorg.](https://github.com/NixOS/nixpkgs/pull/495586/checks?check_run_id=67274708896) Keeps getting OOM-killed locally - I'm trying to bump the RAM on the `darwin.linux-builder` VM to see if I can test it properly.
