From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: drop packages unmaintained upstream
Date: Fri, 02 Jan 2026 16:00:17 +0000
Message-ID: <476061.c3705653604@nixpkgs.nixlore.dev>
In-Reply-To: <476061@nixpkgs.nixlore.dev>
References: <476061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476061#issuecomment-3705653604
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we still add a warning that those packages might be deprecated and removed in the future?

No, I'm sorry that we don't have a perfect solution for this right now. Theoretically you could use `lib.warn` but at least I've never done that, nor have I seen anyone else do it. We have the option to warn about packages without maintainers, but there are still many such packages, especially in core, and that doesn't mean they are unmaintained.
