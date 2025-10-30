From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onetbb
Date: Thu, 30 Oct 2025 19:49:39 +0000
Message-ID: <453597.c3469806198@nixpkgs.nixlore.dev>
In-Reply-To: <453597@nixpkgs.nixlore.dev>
References: <453597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453597#issuecomment-3469806198
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/457069 removes onetbb from the davinci-resolve build closure. It does not fix building onetbb with cuda on i686.
