From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.lix: stack is exec :c
Date: Mon, 28 Sep 2026 09:05:30 +0000
Message-ID: <567777.c5866829564@nixpkgs.nixlore.dev>
In-Reply-To: <567777@nixpkgs.nixlore.dev>
References: <567777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567777#issuecomment-5866829564
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is caused by libucontext lacking the right GNU note for non-exec stacks, pulled via capnp.
