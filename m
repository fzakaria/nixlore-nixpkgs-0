From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: drop dev output from mpv-unwrapped
Date: Sun, 31 May 2026 10:35:35 +0000
Message-ID: <523500.c4586431864@nixpkgs.nixlore.dev>
In-Reply-To: <523500@nixpkgs.nixlore.dev>
References: <523500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523500#issuecomment-4586431864
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fixes the build for structuredAttrs, because `paths` is no longer a nested list. Whatever the final solution may be it would be nice to keep it that way.
