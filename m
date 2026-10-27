From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: drop redundant glslang header patch
Date: Tue, 27 Oct 2026 11:58:57 +0000
Message-ID: <579412.r5666676946@nixpkgs.nixlore.dev>
In-Reply-To: <579412@nixpkgs.nixlore.dev>
References: <579412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579412#pullrequestreview-5666676946
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was at first confused that the patch still applied without failure, but after reviewing the upstream PR I understand this was fixed by adding SPIRV to the include search paths in CMake (so it makes sense that both variants still worked).

Reviewed-by: niklaskorz <niklaskorz@users.noreply.github.com>
