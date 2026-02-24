From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/cygwin: add cross bootstrap tools
Date: Tue, 24 Feb 2026 15:40:39 +0000
Message-ID: <475998.c3953006980@nixpkgs.nixlore.dev>
In-Reply-To: <475998@nixpkgs.nixlore.dev>
References: <475998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475998#issuecomment-3953006980
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/123095#issuecomment-3951950564 to be clear, something like this is what I am thinking.

We can make a "make bootstrap tools" of sorts, but rather than using it to produce something we fetch in a separate eval, we would just directly use it in the native bootstrap. We'd rely on regular substitution rather than fetching a fixed output.
