From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps-ng: fix build on non-Linux
Date: Tue, 27 Jan 2026 23:40:00 +0000
Message-ID: <484432.c3808130926@nixpkgs.nixlore.dev>
In-Reply-To: <484432@nixpkgs.nixlore.dev>
References: <484432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484432#issuecomment-3808130926
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s used to provide `unixtools.watch` on non-Linux platforms. According to the comments, there are no other implementations they can use.
