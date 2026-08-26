From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yutto: 2.2.0 -> 2.3.0
Date: Wed, 26 Aug 2026 14:23:31 +0000
Message-ID: <556743.c5426748917@nixpkgs.nixlore.dev>
In-Reply-To: <556743@nixpkgs.nixlore.dev>
References: <556743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556743#issuecomment-5426748917
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hypothesis_6_136 is removed since it doesn't build. It was added because returns doesn't build with the new version but the problem disappears somehow. It's also fixed upstream but the fix is not included in the release yet.
