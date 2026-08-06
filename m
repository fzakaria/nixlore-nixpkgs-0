From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: srcOnly: generous permissions on `$out`
Date: Thu, 06 Aug 2026 04:56:46 +0000
Message-ID: <549745.c5200550985@nixpkgs.nixlore.dev>
In-Reply-To: <549745@nixpkgs.nixlore.dev>
References: <549745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549745#issuecomment-5200550985
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could as well be an issue with `unzip`, since a potential attacker could just as well modify files before they are copied when they're still writable by world. Maybe `stdenv` should set `umask 755`?
