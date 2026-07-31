From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: fix minimal build
Date: Fri, 31 Jul 2026 14:15:40 +0000
Message-ID: <547200.c5143846351@nixpkgs.nixlore.dev>
In-Reply-To: <547200@nixpkgs.nixlore.dev>
References: <547200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547200#issuecomment-5143846351
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's great, thank you!  How about we apply your patch here rather than adding the unnecessary dependency?  That way it'll be obvious when we can remove the workaround (when we update QEMU and the patch conflicts), whereas an extra dependency can stick around unnoticed forever.
