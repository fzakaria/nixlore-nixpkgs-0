From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltatouch: 1.14.3 -> 2.22.0
Date: Thu, 06 Nov 2025 19:42:52 +0000
Message-ID: <457975.c3499105839@nixpkgs.nixlore.dev>
In-Reply-To: <457975@nixpkgs.nixlore.dev>
References: <457975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457975#issuecomment-3499105839
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed, that the version of libdeltachat is more recent than the one of deltatouch. This can lead to incompatibility problems but I'm not sure how to fix that.

We pin a specific version for deltachat-desktop:
https://github.com/NixOS/nixpkgs/blob/9ede257e039202d04295f9429660b12d66731e88/pkgs/by-name/de/deltachat-desktop/package.nix#L21-L34
I'll do the same for deltatouch.
