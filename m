From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freedv: RADEV1 mode fails to find numpy and closes
Date: Mon, 06 Apr 2026 09:58:13 +0000
Message-ID: <503972.c4191525101@nixpkgs.nixlore.dev>
In-Reply-To: <503972@nixpkgs.nixlore.dev>
References: <503972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503972#issuecomment-4191525101
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been looking into this issue and I suspect that we are not properly setting up the Python run‐time environment, at least on Linux.
