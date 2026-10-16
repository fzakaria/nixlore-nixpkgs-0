From: "Holiu618" <Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: limo
Date: Fri, 16 Oct 2026 13:45:09 +0000
Message-ID: <574214.c6216857149@nixpkgs.nixlore.dev>
In-Reply-To: <574214@nixpkgs.nixlore.dev>
References: <574214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574214#issuecomment-6216857149
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an upstream issue, GCC 16 reduced its transitive standard-library includes.
https://github.com/limo-app/limo/pull/270
