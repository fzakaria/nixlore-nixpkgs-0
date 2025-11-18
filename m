From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang/cmake: scanning for modules fail
Date: Tue, 18 Nov 2025 01:36:29 +0000
Message-ID: <452260.c3544653074@nixpkgs.nixlore.dev>
In-Reply-To: <452260@nixpkgs.nixlore.dev>
References: <452260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452260#issuecomment-3544653074
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does https://github.com/NixOS/nixpkgs/pull/462747 fix this issue? https://github.com/NixOS/nixpkgs/pull/445095 changed the way libc++ headers are made available in the wrapper, which broke `clang-scan-deps`.
