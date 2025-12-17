From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.onetbb
Date: Wed, 17 Dec 2025 23:48:57 +0000
Message-ID: <468506.c3667618856@nixpkgs.nixlore.dev>
In-Reply-To: <468506@nixpkgs.nixlore.dev>
References: <468506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468506#issuecomment-3667618856
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/uxlfoundation/oneTBB/blob/db7891a246cafbb90719c3dee497d96889ca692b/CMakeLists.txt#L160

`message(WARNING "You are building oneTBB as a static library. This is highly discouraged and such configuration is not supported. Consider building a dynamic library to avoid unforeseen issues.")`

:(
