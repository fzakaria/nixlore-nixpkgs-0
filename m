From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.103.0 -> 1.104.1
Date: Tue, 29 Jul 2025 13:05:54 +0000
Message-ID: <429198.c3132457718@nixpkgs.nixlore.dev>
In-Reply-To: <429198@nixpkgs.nixlore.dev>
References: <429198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429198#issuecomment-3132457718
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for `nixpkgs-review`, I totally forgot about the darwin build. I'm not sure since when was it broken, but I can't and won't fix it. We should add `meta.broken = stdenv.hostPlatform.isDarwin` unless someone can work on it
