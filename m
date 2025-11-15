From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: frigate
Date: Sat, 15 Nov 2025 13:42:19 +0000
Message-ID: <461064.c3536501263@nixpkgs.nixlore.dev>
In-Reply-To: <461064@nixpkgs.nixlore.dev>
References: <461064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461064#issuecomment-3536501263
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The likely reason is that we have three protobuf versions in the transitive closure.

This is being squashed in https://github.com/NixOS/nixpkgs/pull/461569.
