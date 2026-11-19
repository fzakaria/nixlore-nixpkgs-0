From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: set meta.mainProgram on Linux
Date: Thu, 19 Nov 2026 15:58:43 +0000
Message-ID: <590488.c7014435251@nixpkgs.nixlore.dev>
In-Reply-To: <590488@nixpkgs.nixlore.dev>
References: <590488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590488#issuecomment-7014435251
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if we did that under `meta` and used `if` to determine if platform is linux, instead of doing the substitution which makes the darwin and linux case not symmetric?
