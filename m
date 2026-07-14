From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskreen: 2.0.4 -> 3.2.1
Date: Tue, 14 Jul 2026 13:35:41 +0000
Message-ID: <472261.c4969763734@nixpkgs.nixlore.dev>
In-Reply-To: <472261@nixpkgs.nixlore.dev>
References: <472261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472261#issuecomment-4969763734
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you could open a new pr with this simplified derivation, I will test and review it on x86 @misumisumi . I can't run it on aarch64, but I can build it.

I think that we should either upgrade or remove this package. The status quo is not great since the source is missing for this version, so it can't be built without using a cached version of the source.
