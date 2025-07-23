From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sbt: wrong jre version + can't override jdk path
Date: Wed, 23 Jul 2025 22:47:20 +0000
Message-ID: <426133.c3110822326@nixpkgs.nixlore.dev>
In-Reply-To: <426133@nixpkgs.nixlore.dev>
References: <426133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426133#issuecomment-3110822326
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think is a NixOS specific issue, moreso a Java backwards-compatibility issue. If Java 11 works then that's fine to use too. I do think we should make the derivation itself Java 8 though, since that's what upstreams builds off of and presumably tests for.
