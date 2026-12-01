From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NASM gets pulled into builds even when not targeting x86
Date: Tue, 01 Dec 2026 14:47:43 +0000
Message-ID: <595230.c7314838247@nixpkgs.nixlore.dev>
In-Reply-To: <595230@nixpkgs.nixlore.dev>
References: <595230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595230#issuecomment-7314838247
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

End goal should be to mark it as only supporting `targetPlatform.isx86`. Either via `badPlatforms = !stdenv.targetPlatform.isx86`, or `platforms = lib.optionals stdenv.targetPlatform.isx86 lib.platforms.whatever-is-supported`.
