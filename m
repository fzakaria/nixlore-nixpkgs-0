From: "ThwyIgo" <ThwyIgo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ulfius: transitive dependencies are not visible to CMake
Date: Tue, 06 Jan 2026 21:04:19 +0000
Message-ID: <477503.c3716347730@nixpkgs.nixlore.dev>
In-Reply-To: <477503@nixpkgs.nixlore.dev>
References: <477503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477503#issuecomment-3716347730
X-GitHub-Login: ThwyIgo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've never submitted a PR for nixpkgs, but this problem seems easy to fix.
I think I can do it by the end of next week (testing takes time).

Furthermore, I'll make curl, jansson, gnutls and yder optional dependencies (enabled by default), since Ulfius made simple compile flags to disable them.

If everything works, I'll take a look at `meshtasticd`.
