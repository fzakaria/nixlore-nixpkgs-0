From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torcs: make it build on hydra, clean up derivation
Date: Thu, 05 Feb 2026 13:27:34 +0000
Message-ID: <487209.c3853657607@nixpkgs.nixlore.dev>
In-Reply-To: <487209@nixpkgs.nixlore.dev>
References: <487209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487209#issuecomment-3853657607
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a go at doing this but it seems that to run the `datainstall` target you need to have already built it, which obviously defeats the purpose. There might be some way to get around it, but probably not trivial
