From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_10: 10.0.0-preview.6 -> 10.0.0-preview.7
Date: Tue, 19 Aug 2025 19:02:47 +0000
Message-ID: <433244.c3201892834@nixpkgs.nixlore.dev>
In-Reply-To: <433244@nixpkgs.nixlore.dev>
References: <433244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433244#issuecomment-3201892834
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GGG-KILLER I think those darwin failures might just be:
> 
> ```
> 2025-08-19T14:58:32.6146110Z error: derivation '/nix/store/i8mzjxcaadlwcfppcrjx2j19lqmqxdq3-aspnetcore-runtime-10.0.0-preview.7.25380.108.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'
> ```
> 
> ?

Lemme test with relaxed sandbox. Or would no sandbox be better?
