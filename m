From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.16.2 -> 1.17.4
Date: Fri, 12 Jun 2026 14:51:40 +0000
Message-ID: <530962.c4692378078@nixpkgs.nixlore.dev>
In-Reply-To: <530962@nixpkgs.nixlore.dev>
References: <530962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530962#issuecomment-4692378078
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is actually electron failing to build rather than opencode-desktop itself, will try to look into it.

The build is OOMing, nice. Given it works ok on aarch64-linux and there's no evidence there's a problem with opencode itself, I'd say this is probably ok to merge, but if someone wants to try to validate nixpkgs-review on x86_64 that would be handy. I'll try with lower parallelism.
