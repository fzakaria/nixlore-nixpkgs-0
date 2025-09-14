From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: C3C: hash mismatched
Date: Sun, 14 Sep 2025 15:50:50 +0000
Message-ID: <442610.c3289644996@nixpkgs.nixlore.dev>
In-Reply-To: <442610@nixpkgs.nixlore.dev>
References: <442610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442610#issuecomment-3289644996
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-ryantm created the [PR updating to 0.7.4](https://github.com/NixOS/nixpkgs/pull/430144) before 0.7.4 was tagged (see https://github.com/c3lang/c3c/tags), which means upstream changed the commit that tag points to. That's a no-go and I expect people to open an upstream issue if we want to continue packaging the software.
EDIT: There already is one: https://github.com/c3lang/c3c/issues/2425
