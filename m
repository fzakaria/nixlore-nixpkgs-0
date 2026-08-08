From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/services/service: add flags and flagFormat options
Date: Sat, 08 Aug 2026 09:27:49 +0000
Message-ID: <546008.c5225513175@nixpkgs.nixlore.dev>
In-Reply-To: <546008@nixpkgs.nixlore.dev>
References: <546008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546008#issuecomment-5225513175
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@state-plumber: the lifting from `process.{flags,flagsFormat}` to `process.argv` is done within `lib` here already. new services can use this as sugar if they like. new environments (consuming the same shared services that already defined those `process` bits) shouldn't really have to think about this feature.
