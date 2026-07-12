From: "sadorowo" <sadorowo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-authentication-service: fix loading of extraConfigFiles
Date: Sun, 12 Jul 2026 10:33:01 +0000
Message-ID: <540397.c4950853243@nixpkgs.nixlore.dev>
In-Reply-To: <540397@nixpkgs.nixlore.dev>
References: <540397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540397#issuecomment-4950853243
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sure that everything was working properly on my system. But change in #540984 won't break my setup because `CREDENTIALS_DIRECTORY` will be enclosed in braces. I decided to choose `%d` because I thought that it is a standard.

Edit: Oh, now I know why I haven't catched this issue.
I've just overriden content of the `ExecStart` but `extraConfigFiles` is also referenced in `ExecStartPre`. I apologise
