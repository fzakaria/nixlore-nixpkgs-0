From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sat, 27 Sep 2025 20:13:49 +0000
Message-ID: <431820.c3342018667@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3342018667
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@greg-hellings 
> I think I might not have written clearly here. I meant when I install cross platform apps on Windows I find it is not uncommon to find that they create C:\Program Files\MyApp\{bin,lib,etc,share} just like they would expect to find on *NIX

Totally understandable. But if we use the same pattern would we not be showing favoritism to cross-platform apps?
I think it could introduce issues for Windows first development. When in the context of an OS, I think it makes sense to treat them like a first class citizen.
I think what you said has merit though, this can be seen as a predicate of how to handle this.
