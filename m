From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Fri, 03 Oct 2025 13:44:30 +0000
Message-ID: <437667.c3365739331@nixpkgs.nixlore.dev>
In-Reply-To: <437667@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#issuecomment-3365739331
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the previous version of the change I removed this https://github.com/NixOS/nixpkgs/pull/437667/files#diff-c76c11e72daf9319e6bb9ea02181875ba039cc57371330a131fe3ccd867f36a8L301-L302.
We ended up with the runtime directory being overridden even though it was not used by an instance using TCP sockets...
