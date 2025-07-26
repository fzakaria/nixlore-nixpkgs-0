From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Sat, 26 Jul 2025 01:02:20 +0000
Message-ID: <426401.c3120864550@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3120864550
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benaryorg This is the only way I found that works (passes tests) if we want to override `snappy` for ceph:

https://github.com/nh2/nixpkgs/compare/924ab7b0eeb4f1970101f6b7d9949bb9aeda232e...8c9774a3e323121a4242e603c41abc2ffeb734e9
