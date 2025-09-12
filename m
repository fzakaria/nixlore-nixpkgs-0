From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: searxng
Date: Fri, 12 Sep 2025 04:48:59 +0000
Message-ID: <442264.c3283653733@nixpkgs.nixlore.dev>
In-Reply-To: <442264@nixpkgs.nixlore.dev>
References: <442264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442264#issuecomment-3283653733
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because of typer-slim being included now, so the dependency will need to be relaxed.
I did this in #439057 but will make a separate PR
