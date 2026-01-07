From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/test-driver: `retry` function `timeout` parameter is a tries counter
Date: Wed, 07 Jan 2026 17:34:11 +0000
Message-ID: <470809.c3719971110@nixpkgs.nixlore.dev>
In-Reply-To: <470809@nixpkgs.nixlore.dev>
References: <470809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470809#issuecomment-3719971110
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now a monotonic timer with #474139, and now in `master`.

I do not implement the delay suggestion as I do not have a direct use-case for it.
