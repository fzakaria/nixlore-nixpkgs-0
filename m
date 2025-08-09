From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tests.fetchtorrent.{http,magnet}-link-rqbit
Date: Sat, 09 Aug 2025 19:26:10 +0000
Message-ID: <432001.c3172051653@nixpkgs.nixlore.dev>
In-Reply-To: <432001@nixpkgs.nixlore.dev>
References: <432001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432001#issuecomment-3172051653
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've taken the approach @roberth suggested in #432330.

I strongly considered a hard cut, as @ToasterUwU suggests, but eventually decided against it on the basis that, if there is anyone reliant on the erroneous behaviour, there's no way I could think of to do a hard cut while warning them that they're using a FOD that won't rebuild.
