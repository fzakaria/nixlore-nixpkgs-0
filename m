From: "Qusic" <Qusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: add sdl3 client
Date: Thu, 23 Oct 2025 23:35:44 +0000
Message-ID: <439680.c3439795943@nixpkgs.nixlore.dev>
In-Reply-To: <439680@nixpkgs.nixlore.dev>
References: <439680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439680#issuecomment-3439795943
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we want to remove gtk2 now or not? What is the plan with that?

Personally I think we can just keep sdl2 build until it's completely removed from upstream codebase. Because even after deprecation, bug fixes are still accepted for sdl2, for example, https://github.com/FreeRDP/FreeRDP/pull/11685.

Let's ping the maintainer again @peterhoeg and see his comments.
