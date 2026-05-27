From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: mark insecure
Date: Wed, 27 May 2026 14:04:08 +0000
Message-ID: <523800.c4555243863@nixpkgs.nixlore.dev>
In-Reply-To: <523800@nixpkgs.nixlore.dev>
References: <523800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523800#issuecomment-4555243863
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I does not work as-is on neither cuda or rocm, that's why there are other changes in my PR

I'm surprised it even builds like that, because the old version didn't
