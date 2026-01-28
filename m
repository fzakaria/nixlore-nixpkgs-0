From: "ThwyIgo" <ThwyIgo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ulfius: fix dependencies propagation.
Date: Wed, 28 Jan 2026 13:20:11 +0000
Message-ID: <478129.c3811276490@nixpkgs.nixlore.dev>
In-Reply-To: <478129@nixpkgs.nixlore.dev>
References: <478129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478129#issuecomment-3811276490
X-GitHub-Login: ThwyIgo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello,
> 
> Do you plan to remove the duplicated dependencies from `meshtasticd` too ?

Yes. I rebased on master again and the problem in https://github.com/NixOS/nixpkgs/pull/478129#issuecomment-3725024149 got magically fixed. I got meshtasticd running just fine removing the dependencies.
