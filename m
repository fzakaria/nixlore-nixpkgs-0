From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchMavenArtifact: enable strictDeps, enable structuredAttrs
Date: Sat, 22 Aug 2026 10:00:08 +0000
Message-ID: <552757.c5379663621@nixpkgs.nixlore.dev>
In-Reply-To: <552757@nixpkgs.nixlore.dev>
References: <552757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552757#issuecomment-5379663621
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by invalidating the hash and building `nix-build -A sqlite-jdbc.src` - got the same hash back.
