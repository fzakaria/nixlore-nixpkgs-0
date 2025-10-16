From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: time (aarch64-darwin)
Date: Thu, 16 Oct 2025 18:43:47 +0000
Message-ID: <452394.c3412347640@nixpkgs.nixlore.dev>
In-Reply-To: <452394@nixpkgs.nixlore.dev>
References: <452394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452394#issuecomment-3412347640
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken by https://github.com/NixOS/nixpkgs/pull/442631. `__sighandler_t` is glibc-specific. The upstream bug is https://savannah.gnu.org/bugs/?66450. The patch used here was proposed as a fix, but https://lists.gnu.org/archive/html/bug-time/2025-10/msg00000.html is probably a better fix. I’ve opened https://github.com/NixOS/nixpkgs/pull/452676 with that patch as a fix.
