From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: renderdoc: derivation builds but does not install Python modules
Date: Tue, 02 Jun 2026 23:29:59 +0000
Message-ID: <472838.c4607806478@nixpkgs.nixlore.dev>
In-Reply-To: <472838@nixpkgs.nixlore.dev>
References: <472838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472838#issuecomment-4607806478
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm sorry to bring bad news, but in https://github.com/NixOS/nixpkgs/pull/527337 i propose not building the bindings altogether, as it relies on unmaintained broken build dependencies, and it will only be a question about time until we drop the only workaround (python3.12) from nixpkgs
