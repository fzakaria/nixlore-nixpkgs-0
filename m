From: "felissedano" <felissedano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetuml: crash on startup
Date: Thu, 15 Oct 2026 00:59:34 +0000
Message-ID: <573956.c6181921559@nixpkgs.nixlore.dev>
In-Reply-To: <573956@nixpkgs.nixlore.dev>
References: <573956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573956#issuecomment-6181921559
X-GitHub-Login: felissedano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it is very likely to be the issue of jdk version mismatch. The derivation uses nixpkgs' `jdk` package which is still on java 21 despite the lts version should be java 25 now. Thanks for pointing it out, I will look into it.
