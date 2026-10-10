From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL2_mixer: use vorbisfile
Date: Sat, 10 Oct 2026 21:14:54 +0000
Message-ID: <572514.c6102248120@nixpkgs.nixlore.dev>
In-Reply-To: <572514@nixpkgs.nixlore.dev>
References: <572514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572514#issuecomment-6102248120
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for using actual linking SOs instead of dlopen to dyanmically load stuff. Saves on rpath patches and is generally more stable. We do the same for most other sdl packages
