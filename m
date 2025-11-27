From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protols: fix well-known types/imports support
Date: Thu, 27 Nov 2025 01:43:31 +0000
Message-ID: <465302.c3583895712@nixpkgs.nixlore.dev>
In-Reply-To: <465302@nixpkgs.nixlore.dev>
References: <465302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465302#issuecomment-3583895712
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well-known types/imports support in protols depends on *.proto files provided by protobuf, which are not shipped with protols. protols finds these files using pkg-config in runtime, but pkg-config was not a dependency of protols in nixpkgs.

But is the protobuf coming from the same Nixpkgs checkout always relevant? Is it possible that some users want to use protobuf from their project or host system?
