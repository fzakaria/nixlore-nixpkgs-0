From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: 32.0 -> 32.1
Date: Fri, 12 Sep 2025 07:04:33 +0000
Message-ID: <442183.c3284027220@nixpkgs.nixlore.dev>
In-Reply-To: <442183@nixpkgs.nixlore.dev>
References: <442183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442183#issuecomment-3284027220
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Looks like a small release, shall we add some reverse dependencies into passthru as smoketests?
> 
> That sounds like a fantastic idea; what's a good example that also has a NixOS test?

We already have `grpc` and `python3Packages.protobuf`. I agree, we could add more to have more confidence.
