From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: make libraries available at runtime
Date: Sat, 03 Oct 2026 13:28:13 +0000
Message-ID: <569793.c5969622710@nixpkgs.nixlore.dev>
In-Reply-To: <569793@nixpkgs.nixlore.dev>
References: <569793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569793#issuecomment-5969622710
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `lib.optionals stdenv.hostPlatform.isLinux` so it only happens in linux.
