From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecl: only apply gcc15 compat patches for gcc
Date: Sat, 03 Jan 2026 06:59:20 +0000
Message-ID: <476503.c3706843533@nixpkgs.nixlore.dev>
In-Reply-To: <476503@nixpkgs.nixlore.dev>
References: <476503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476503#issuecomment-3706843533
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally speaking, conditionally applying patch is not favorable, but here the conditional one is Linux. Considering that Linux is usually tested first, the probability of broken patch not being discovered is very low.
