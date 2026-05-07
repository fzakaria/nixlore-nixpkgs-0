From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: 0.0.21 -> 0.0.22
Date: Thu, 07 May 2026 22:20:01 +0000
Message-ID: <517827.c4401597129@nixpkgs.nixlore.dev>
In-Reply-To: <517827@nixpkgs.nixlore.dev>
References: <517827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517827#issuecomment-4401597129
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `./result/bin/t3code --version` and it returned `v0.0.21` and I think this is an [upstream problem](https://github.com/pingdotgg/t3code/blob/f4c9418d40358f61e4e9236992c0620d06c4bea3/apps/server/package.json#L3). If needed we can always apply [this patch](https://github.com/pingdotgg/t3code/commit/35721d9a08b225c4a3752f322ae4daccbeaa564e).
