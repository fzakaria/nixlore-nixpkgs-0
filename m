From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: 1.9.0 -> 1.10.0
Date: Thu, 13 Nov 2025 06:00:56 +0000
Message-ID: <461152.c3525617333@nixpkgs.nixlore.dev>
In-Reply-To: <461152@nixpkgs.nixlore.dev>
References: <461152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461152#issuecomment-3525617333
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just find the new `updateScript` cannot update `cargoHash`, which makes kanata fail to build. (This PR builds fine.)
