From: "xela-zone" <xela-zone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grimmory: update frontend pnpmDeps to fetcherVersion 5
Date: Thu, 19 Nov 2026 20:04:55 +0000
Message-ID: <590066.c7020765206@nixpkgs.nixlore.dev>
In-Reply-To: <590066@nixpkgs.nixlore.dev>
References: <590066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590066#issuecomment-7020765206
X-GitHub-Login: xela-zone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

interestingly, the aarch64 build would have been failing before aswell, for a different reason. the deps.json was generated for x86 64, rather than for both. so it can't b uild correctly on aarcxh64 before or after this change :\
, especially since i dnd't touch the deps at all...

will add a commit that fixes that.
