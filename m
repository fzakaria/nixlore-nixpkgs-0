From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chawan: 0.2.2 -> 0.3.0
Date: Sun, 23 Nov 2025 19:08:34 +0000
Message-ID: <464253.c3568248877@nixpkgs.nixlore.dev>
In-Reply-To: <464253@nixpkgs.nixlore.dev>
References: <464253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464253#issuecomment-3568248877
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your reviewing!

>try removing the mancha patch

`mancha perl` still works after [removing](https://github.com/NixOS/nixpkgs/pull/464253/commits/803f48bb46df27c2930039c1dea55e05c4e75187) the patch.
`mancha -k perl` still shows the error message reported in #346082.

>the dependencies in buildInputs aren't used since 0.2.0.

Should `ncurses` and `zlib` be dropped from buildInputs?: https://github.com/NixOS/nixpkgs/pull/464253/commits/744e0472acbd8d225ca61cd084a483b00cfebb66
