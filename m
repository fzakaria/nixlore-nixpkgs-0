From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh-unwrapped: 4.3.2 -> 4.4.0
Date: Sun, 05 Jul 2026 07:44:28 +0000
Message-ID: <538324.c4885279937@nixpkgs.nixlore.dev>
In-Reply-To: <538324@nixpkgs.nixlore.dev>
References: <538324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538324#issuecomment-4885279937
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have to backport this because 4.3.2 includes a subprocess bug that breaks output redirection.
