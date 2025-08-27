From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuspell: build man pages in separate derivation
Date: Wed, 27 Aug 2025 16:54:49 +0000
Message-ID: <437567.c3228994179@nixpkgs.nixlore.dev>
In-Reply-To: <437567@nixpkgs.nixlore.dev>
References: <437567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437567#issuecomment-3228994179
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should be thinking of a clean way to split documentation into separate derivations where possible without making this more confusing for users as a Nixpkgs wide convention – instead of relying on outputs which just reduces download size.

What are the distinctions between these? Don't they both mostly have identical benefits?

Also FWIW, why _are_ we doing `passthru.man` instead of `outputs = [ "out" "man" ]`? I don't quite understand the difference here, which could definitely just be inexperience talking.
