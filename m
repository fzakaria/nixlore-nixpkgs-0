From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {cosmic-bg,cosmic-viewer}: Include nasm only when targeting x86 arch
Date: Mon, 30 Nov 2026 23:25:39 +0000
Message-ID: <595807.c7295103912@nixpkgs.nixlore.dev>
In-Reply-To: <595807@nixpkgs.nixlore.dev>
References: <595807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595807#issuecomment-7295103912
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (`diffoscopeMinimal` on x86_64-linux also finds no real difference when I remove it, so maybe this could be dropped completely?)

Maybe, but since the upstream .deb package depends on it, it probably needs it, so it is probably a good idea to add it
