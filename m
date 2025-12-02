From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: 0.2.3 -> 0.2.4
Date: Tue, 02 Dec 2025 12:27:50 +0000
Message-ID: <467071.c3601789073@nixpkgs.nixlore.dev>
In-Reply-To: <467071@nixpkgs.nixlore.dev>
References: <467071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467071#issuecomment-3601789073
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unable to find libclang: "couldn't find any valid shared libraries matching: ['libclang.dylib'], set the ```
> LIBCLANG_PATH
> ```
> 
>  environment variable to a path where one of these files can be found (invalid: [])"

Probably wants `rustPlatform.bindgenHook`
