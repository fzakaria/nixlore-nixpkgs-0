From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantor: fix dependencies
Date: Fri, 04 Sep 2026 21:16:57 +0000
Message-ID: <544033.c5546548453@nixpkgs.nixlore.dev>
In-Reply-To: <544033@nixpkgs.nixlore.dev>
References: <544033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544033#issuecomment-5546548453
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no runtime dlopen failure. The issue was a build-time link collision.
