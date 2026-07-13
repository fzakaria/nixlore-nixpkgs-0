From: "stevecheckoway" <stevecheckoway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rbenv: installPhase doesn't install everything
Date: Mon, 13 Jul 2026 17:42:19 +0000
Message-ID: <541138.c4960873859@nixpkgs.nixlore.dev>
In-Reply-To: <541138@nixpkgs.nixlore.dev>
References: <541138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541138#issuecomment-4960873859
X-GitHub-Login: stevecheckoway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fzakaria, I briefly looked at what Debian does to package this and they install the man page but not the `rbenv.d` directory so I did the same thing in #541542.
