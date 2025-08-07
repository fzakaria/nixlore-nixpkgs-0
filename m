From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geoclue2: occasional null pointer dereference
Date: Thu, 07 Aug 2025 23:51:27 +0000
Message-ID: <431553.c3166160902@nixpkgs.nixlore.dev>
In-Reply-To: <431553@nixpkgs.nixlore.dev>
References: <431553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431553#issuecomment-3166160902
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only use the library part (as it is a pretty hard dependency of some things I wanted to package years ago, but I don't use the related functionality), sorry. But as general debugging procedures: when a rebuild yields a daemon crash, and you just restart the service a bunch of times (possibly a lot of times, like 30) — does it also crash 10% of time, or are there bad builds that always crash?
