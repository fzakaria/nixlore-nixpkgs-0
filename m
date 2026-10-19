From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: add configure target for aarch64
Date: Mon, 19 Oct 2026 16:38:39 +0000
Message-ID: <574615.c6272201342@nixpkgs.nixlore.dev>
In-Reply-To: <574615@nixpkgs.nixlore.dev>
References: <574615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574615#issuecomment-6272201342
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, @thillux, adopted that patch and updated commit wording. Last action here is to test cross compilation to all these different arches, and ensure they all pass. I assume the build matrix should also cover older versions of openssl? Not exactly sure which pkgs this will affect.
