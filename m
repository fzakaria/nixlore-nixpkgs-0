From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] bcachefs-tools: 1.31.7 -> 1.31.11
Date: Tue, 21 Oct 2025 15:55:06 +0000
Message-ID: <454223.c3427382288@nixpkgs.nixlore.dev>
In-Reply-To: <454223@nixpkgs.nixlore.dev>
References: <454223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454223#issuecomment-3427382288
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason versionCheckHook is not respecting meta.mainProgram?

I suggest you disable versionCheckHook on 25.11.
That's what I did in #452659.
