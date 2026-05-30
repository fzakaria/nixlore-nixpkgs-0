From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: balena-cli: has empty `@balena/compose-parser/bin/`, breaking `balena push`
Date: Sat, 30 May 2026 20:49:44 +0000
Message-ID: <525202.c4584681631@nixpkgs.nixlore.dev>
In-Reply-To: <525202@nixpkgs.nixlore.dev>
References: <525202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525202#issuecomment-4584681631
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I see. I acknowledge that this postInstall script needs to be run, however this is a bit too hard for me to fix it properly, especially if I want to keep the automatic version bumps working. I am not motivated to work on this because I am not actively using this package anymore:

- https://github.com/NixOS/nixpkgs/pull/526122
