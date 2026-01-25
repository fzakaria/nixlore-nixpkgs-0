From: "neilforrest" <neilforrest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdrpp: core dump during start
Date: Sun, 25 Jan 2026 00:09:09 +0000
Message-ID: <467610.c3795727249@nixpkgs.nixlore.dev>
In-Reply-To: <467610@nixpkgs.nixlore.dev>
References: <467610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467610#issuecomment-3795727249
X-GitHub-Login: neilforrest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the comments above I have create a PR to fix this. This is based on the idea of modifying the paths using a temporary copy of the config so as not to affect any other in-memory usage of the original config.

https://github.com/NixOS/nixpkgs/pull/483506
