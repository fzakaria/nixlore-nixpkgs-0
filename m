From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harper: 1.4.1 -> 1.5.1
Date: Tue, 27 Jan 2026 22:17:22 +0000
Message-ID: <482827.c3807799628@nixpkgs.nixlore.dev>
In-Reply-To: <482827@nixpkgs.nixlore.dev>
References: <482827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482827#issuecomment-3807799628
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vsix FOD need only succeed once on hydra, and then it will be cached. I'll go ahead and merge this. I opened https://github.com/NixOS/nixpkgs/issues/484547 so we don't forget to implement a long-term fix
