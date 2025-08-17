From: "dabao1955" <dabao1955@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruri: 3.8 -> 3.9.1
Date: Sun, 17 Aug 2025 06:10:15 +0000
Message-ID: <434384.r3126205051@nixpkgs.nixlore.dev>
In-Reply-To: <434384@nixpkgs.nixlore.dev>
References: <434384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434384#pullrequestreview-3126205051
X-GitHub-Login: dabao1955
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this patch would be difficult to upstream.  
On one hand, most distributions use `cmake --install` to install targets.  
On the other hand, users who build manually also rely on `ninja install` or `make install` to install targets.  
Applying this patch upstream might confuse users.
