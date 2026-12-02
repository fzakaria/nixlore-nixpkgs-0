From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] portmod, tes3cmd, tr-patcher: enable on darwin
Date: Wed, 02 Dec 2026 05:12:16 +0000
Message-ID: <596342.c7335688797@nixpkgs.nixlore.dev>
In-Reply-To: <596342@nixpkgs.nixlore.dev>
References: <596342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596342#issuecomment-7335688797
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHA runners always fail portmod on linux because of bwrap, can't create user namespaces there.
