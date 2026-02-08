From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sun, 08 Feb 2026 13:29:58 +0000
Message-ID: <487045.c3867174770@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#issuecomment-3867174770
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest I'm really not a fan of this change. Having such a huge diff is not very maintainable and adds little to no benefits as opposed of my previous approach.
I also tried making it such that there would be no vendoring, however that is near impossible without completly rewriting the upstream build script, wich is not within scope
