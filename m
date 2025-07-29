From: "Vuks69" <Vuks69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: init at 0.2.13
Date: Tue, 29 Jul 2025 19:50:08 +0000
Message-ID: <425607.c3133832608@nixpkgs.nixlore.dev>
In-Reply-To: <425607@nixpkgs.nixlore.dev>
References: <425607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425607#issuecomment-3133832608
X-GitHub-Login: Vuks69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's unfortunate - Kiro distributes the linux tarball as a "universal" package, which I assumed meant it's for all architectures. Turns out they most likely meant it's for all distributions (given the other linux package is a .deb file). The darwin packages should work correctly, as they're explicitly for x64 and Apple ARM.
I'll remove the linux arm package and ask on their discord about linux arm support.
