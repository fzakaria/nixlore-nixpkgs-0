From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadlock-mod-manager: 1.1.0 -> 2.3.0; deadlock-mod-manager-cef: init
Date: Fri, 13 Nov 2026 02:52:08 +0000
Message-ID: <576813.c6842368502@nixpkgs.nixlore.dev>
In-Reply-To: <576813@nixpkgs.nixlore.dev>
References: <576813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576813#issuecomment-6842368502
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is giving me a headache, but I think I finally got that bug fixed

I also am now just vendoring both the webkit and CEF versions, so they can both be used. (I've seen people have issues with both versions depending on the system, so I figured why not vendor them both, let people choose which one works best)
