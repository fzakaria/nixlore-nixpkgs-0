From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: fix cygwin build
Date: Fri, 05 Dec 2025 20:24:38 +0000
Message-ID: <468210.c3618485235@nixpkgs.nixlore.dev>
In-Reply-To: <468210@nixpkgs.nixlore.dev>
References: <468210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468210#issuecomment-3618485235
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI this package actually did build successfully on cygwin, but it didn't output a shared lib or implib.

I suspect you will want to use the Unix build system for Cygwin?
