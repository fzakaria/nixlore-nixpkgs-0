From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvBootstrapTools: fix build by fetching pie fix commit
Date: Fri, 03 Oct 2025 18:14:12 +0000
Message-ID: <448220.c3366745789@nixpkgs.nixlore.dev>
In-Reply-To: <448220@nixpkgs.nixlore.dev>
References: <448220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448220#issuecomment-3366745789
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron Yes. I think what should happen is when next time staging-next -> master comes around,

- If this hasn't landed in a GCC release, we move that patch to gcc itself
- If it has landed in a GCC release we bump to that and remove this patch
