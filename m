From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stub-ld: shrink build closure and re-enable i686 version on x86_64
Date: Sun, 08 Mar 2026 07:55:54 +0000
Message-ID: <497575.c4018592522@nixpkgs.nixlore.dev>
In-Reply-To: <497575@nixpkgs.nixlore.dev>
References: <497575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497575#issuecomment-4018592522
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get gcc's preprocessor to merge everything together. That should make it more robust in the face of stage0-posix updates.
