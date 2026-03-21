From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jdk11: package version doesn't match binary version
Date: Sat, 21 Mar 2026 23:54:52 +0000
Message-ID: <502023.c4104934138@nixpkgs.nixlore.dev>
In-Reply-To: <502023@nixpkgs.nixlore.dev>
References: <502023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502023#issuecomment-4104934138
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openjdk/jdk11u/compare/jdk-11.0.31+0...jdk-11.0.31+1 It looks like the version didn't get incremented until the +1 build, so this does match the binary version.
