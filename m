From: "stanpapa" <stanpapa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: 2.11.2 -> 2.13.1
Date: Thu, 09 Jul 2026 16:34:10 +0000
Message-ID: <537092.c4927380021@nixpkgs.nixlore.dev>
In-Reply-To: <537092@nixpkgs.nixlore.dev>
References: <537092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537092#issuecomment-4927380021
X-GitHub-Login: stanpapa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `libintPsi4` build fails because of `enableContracted = false;`. I've [asked](https://github.com/evaleev/libint/issues/425) the libint developers whether this is a bug or not.
