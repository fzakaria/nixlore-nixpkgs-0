From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMavenPackage: use generate-cacerts.pl to populate trust store
Date: Tue, 02 Sep 2025 21:02:45 +0000
Message-ID: <437528.c3246780007@nixpkgs.nixlore.dev>
In-Reply-To: <437528@nixpkgs.nixlore.dev>
References: <437528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437528#issuecomment-3246780007
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you can very well conceive of it as a package, especially if you include the perl environment that it needs with it. The name of `generate-cacerts` might be wrong, sure, but you could imagine `nixpkgs-keystone-ca-tool` or something like that to gate it to its appropriate usecase.

The other way to do this would be to create a passthru on some derivation (`jre`? `jdk`?) that exposes it. Use whatever `thisIsPrivate` name that's needed.
