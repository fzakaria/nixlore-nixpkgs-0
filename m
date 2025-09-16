From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] curl: enable HTTP/3 support by default
Date: Tue, 16 Sep 2025 18:48:41 +0000
Message-ID: <435914.c3299946679@nixpkgs.nixlore.dev>
In-Reply-To: <435914@nixpkgs.nixlore.dev>
References: <435914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435914#issuecomment-3299946679
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ngtcp2 + OpenSSL seems to be still marked as experimental, not sure if we actually want to ship this then
https://github.com/ngtcp2/ngtcp2/blob/2334b653df8a8ec9bafe6a1f2bf3ed30db6e9ef1/README.rst?plain=1#L69
