From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: don't strip upstream binaries on darwin
Date: Thu, 09 Jul 2026 03:57:25 +0000
Message-ID: <528893.c4921427016@nixpkgs.nixlore.dev>
In-Reply-To: <528893@nixpkgs.nixlore.dev>
References: <528893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528893#issuecomment-4921427016
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gabrielsoldani Yes, I think you're right here, there's not much value in stripping this binary package regardless of the llvm-strip bug.
