From: "tristan957" <tristan957@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samurai: fix darwin build by clearing LDLIBS
Date: Thu, 15 Oct 2026 18:18:31 +0000
Message-ID: <573015.c6199159239@nixpkgs.nixlore.dev>
In-Reply-To: <573015@nixpkgs.nixlore.dev>
References: <573015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573015#issuecomment-6199159239
X-GitHub-Login: tristan957
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not super familiar with nixpkgs, macOS, and clang, but would it be better to add whatever provides `-lrt` to the build inputs? Is this an upstream bug? I could work on submitting a patch if so.
