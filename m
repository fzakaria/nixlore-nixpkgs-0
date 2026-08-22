From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilinos: 16.1.0 -> 17.3.0
Date: Sat, 22 Aug 2026 08:56:24 +0000
Message-ID: <483094.c5379427154@nixpkgs.nixlore.dev>
In-Reply-To: <483094@nixpkgs.nixlore.dev>
References: <483094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483094#issuecomment-5379427154
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`trilinos` was packaged for `xyce`. Given that this version is not yet supported by `xyce` we need to keep it. If somebody wants the latest `trilinos` for other purposes, we should make a second package: one with a version compatible with `xyce`, and the other following the `latest`.
