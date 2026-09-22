From: "t-monaghan" <t-monaghan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mockery{,_2}: use buildGo127Module
Date: Tue, 22 Sep 2026 23:21:20 +0000
Message-ID: <565040.c5785961912@nixpkgs.nixlore.dev>
In-Reply-To: <565040@nixpkgs.nixlore.dev>
References: <565040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565040#issuecomment-5785961912
X-GitHub-Login: t-monaghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd assume that it is idiomatic for go mockery to build with nixpkgs default version of golang, and where consuming packages need a newer version they can bump the build like I have in sesh. I'm not confident of this, and would be eager to hear from someone on this.

I'd also be curious to know if packages still building with go 1.26 can consume mockery built with 1.27.
