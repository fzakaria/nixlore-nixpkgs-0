From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maven: 3.10.1 -> 3.10.2
Date: Tue, 24 Nov 2026 14:04:37 +0000
Message-ID: <592019.c7133802130@nixpkgs.nixlore.dev>
In-Reply-To: <592019@nixpkgs.nixlore.dev>
References: <592019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592019#issuecomment-7133802130
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran nixpkgs-review. I had to exclude `dependency-track` because it has a downstream dependency to .NET which hangs indefinitely when building on aarch64-darwin. `mvnd` doesn't build on `aarch64-darwin` as well, but I think that's related to the Graal update here: https://github.com/NixOS/nixpkgs/pull/584843.
