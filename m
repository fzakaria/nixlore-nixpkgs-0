From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs/npm: nodejs's util.h shadows util.h from the macOS sdk (breaks node-pty)
Date: Fri, 31 Oct 2025 15:59:24 +0000
Message-ID: <457238.c3473754755@nixpkgs.nixlore.dev>
In-Reply-To: <457238@nixpkgs.nixlore.dev>
References: <457238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457238#issuecomment-3473754755
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. but those patches can be removed with this trick and than it's less custom code. It's also not clear to me what the side-effect of this patch is.
