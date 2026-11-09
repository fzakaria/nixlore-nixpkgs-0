From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json_c: 0.18 -> 0.19
Date: Mon, 09 Nov 2026 21:30:18 +0000
Message-ID: <560095.c6751966271@nixpkgs.nixlore.dev>
In-Reply-To: <560095@nixpkgs.nixlore.dev>
References: <560095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560095#issuecomment-6751966271
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, looks like I didn't catch this one when building into reverse dependencies.

Here's a relevant upstream issue that explains the situation and links a patch that should fix the warnings when compiling C++: https://github.com/json-c/json-c/issues/941. Might be worth applying if there are multiple build failures caused by this. (Would have to go through a staging cycle, of course.)

But I guess the value of dnf5's `-Wall -Wextra -Werror` for us (as nixpkgs) is also a little questionable. 🤔
