From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix eval for native LLVM
Date: Sun, 23 Nov 2025 12:46:57 +0000
Message-ID: <463361.c3567920133@nixpkgs.nixlore.dev>
In-Reply-To: <463361@nixpkgs.nixlore.dev>
References: <463361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463361#issuecomment-3567920133
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, while eval does succeed with this, `pkgs.stdenv.cc` still seems to be `gcc`.
https://github.com/user-attachments/assets/b650eca8-4db5-4fde-b230-053dea8c607c

So i guess "Making it usable will be a follow up PR." entails a bit more than just fixing eval.
