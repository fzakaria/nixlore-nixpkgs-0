From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminusdb: link Nixpkgs jemalloc statically
Date: Fri, 20 Nov 2026 23:55:08 +0000
Message-ID: <590492.c7053605678@nixpkgs.nixlore.dev>
In-Reply-To: <590492@nixpkgs.nixlore.dev>
References: <590492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590492#issuecomment-7053605678
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changes lgtm, my only concern is the adoption of jemalloc. Any change to jemalloc has to go through staging ([example](https://github.com/NixOS/nixpkgs/pull/552698)), are you well versed with that?
