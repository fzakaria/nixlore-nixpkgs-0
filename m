From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nebula: enable reloadable configuration
Date: Sat, 27 Sep 2025 23:01:58 +0000
Message-ID: <444668.c3342099461@nixpkgs.nixlore.dev>
In-Reply-To: <444668@nixpkgs.nixlore.dev>
References: <444668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444668#issuecomment-3342099461
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we could add a second test for this instead of packing it into the existing test? Then it would be easier to write the reload test, and the existing test won't become even more complicated.

That was also my initial direction but I went back to extensions to avoid duplicating the helpers for creating certs etc.. Especially as the current tests seem fairly in-depth and I wanted to match this appropriately.
