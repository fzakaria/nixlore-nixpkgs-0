From: "bastimeyer" <bastimeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink: disable broken tests on darwin
Date: Wed, 29 Apr 2026 12:42:20 +0000
Message-ID: <513047.c4343745698@nixpkgs.nixlore.dev>
In-Reply-To: <513047@nixpkgs.nixlore.dev>
References: <513047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513047#issuecomment-4343745698
X-GitHub-Login: bastimeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but no tagged release yet

Release 8.4.0 is already scheduled, but it's currently blocked by something else, which will hopefully be resolved soon.

> It does, but it's also 4 separate commits.

You can simply apply the commit range:
`21972636de8ac328f81027eac3d9ec9b6df0de5a~1...214571bb462a3faae69e92ea80158e5c3cffe26e`

- https://github.com/streamlink/streamlink/compare/21972636de8ac328f81027eac3d9ec9b6df0de5a~1...214571bb462a3faae69e92ea80158e5c3cffe26e
- https://github.com/streamlink/streamlink/compare/21972636de8ac328f81027eac3d9ec9b6df0de5a~1...214571bb462a3faae69e92ea80158e5c3cffe26e.patch
