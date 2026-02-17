From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/librechat: Cannot use uploaded images/files
Date: Tue, 17 Feb 2026 05:31:30 +0000
Message-ID: <491279.c3912364033@nixpkgs.nixlore.dev>
In-Reply-To: <491279@nixpkgs.nixlore.dev>
References: <491279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491279#issuecomment-3912364033
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report! I knew about this bug but it's great to see publicly documented. I wanted to get https://github.com/NixOS/nixpkgs/pull/481465 in first before starting to tackle this, but I kinda forgot about it.

I think the solution is adding some of the remaining services from the docker compose file that are related to RAG.

Feel free to give this a shot, I'll be somewhat busy for figuring this out, but I can review your PR.
