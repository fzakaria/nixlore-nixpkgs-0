From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: docker-language-server
Date: Tue, 04 Nov 2025 07:39:03 +0000
Message-ID: <458182.c3484304437@nixpkgs.nixlore.dev>
In-Reply-To: <458182@nixpkgs.nixlore.dev>
References: <458182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458182#issuecomment-3484304437
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @kirillrdy per the tests disabling:

https://github.com/NixOS/nixpkgs/blob/edc92c5860255bf25d7e49e0fb9be9d3dcb8696b/pkgs/by-name/do/docker-language-server/package.nix#L27-L32

It would have been nice if there was a comment explaining why these are disabled (I suspect it is sandbox issues). Also it would have been great if there was a more declarative way to do that :)
