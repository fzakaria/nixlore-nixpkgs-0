From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] curl: enable HTTP/3 support by default
Date: Tue, 09 Sep 2025 04:31:34 +0000
Message-ID: <435914.r3199161125@nixpkgs.nixlore.dev>
In-Reply-To: <435914@nixpkgs.nixlore.dev>
References: <435914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435914#pullrequestreview-3199161125
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a good idea, as discussed on Matrix.

I agree that ngtcp2 + OpenSSL 3.5 seems like the obvious route here. AIUI, it does not have the issues of OpenSSL’s native QUIC implementation.
