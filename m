From: "ckstevenson" <ckstevenson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-artifacts-credprovider: add multi-platform support
Date: Wed, 31 Dec 2025 10:20:57 +0000
Message-ID: <475397.c3701917387@nixpkgs.nixlore.dev>
In-Reply-To: <475397@nixpkgs.nixlore.dev>
References: <475397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475397#issuecomment-3701917387
X-GitHub-Login: ckstevenson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, thanks
> 
> The only reason Mac wasn't included was that I don't have one easily accessible for testing.

Makes sense. If you need me to test dotnet packages on a Mac, I can do that for you. Seeing as the dotnet runtime is cross platform, and this is a Microsoft application, I personally would trust it works. Unsure if this is bad practice though for packaging applications or against guidelines.
