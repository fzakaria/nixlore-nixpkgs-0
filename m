From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandora-launcher: init at 5.2.2
Date: Fri, 22 May 2026 16:11:58 +0000
Message-ID: <510425.c4520441678@nixpkgs.nixlore.dev>
In-Reply-To: <510425@nixpkgs.nixlore.dev>
References: <510425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510425#issuecomment-4520441678
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. I forgot to test launching an actual instance... and also to use `makeWrapperArgs` correctly after setting `__structuredAttrs = true;`... I'm sorry for that. Fixed it.
