From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-yarn-deps: use undici and EnvHttpProxyAgent to support proxies
Date: Sun, 25 Oct 2026 14:47:42 +0000
Message-ID: <567156.c6399081148@nixpkgs.nixlore.dev>
In-Reply-To: <567156@nixpkgs.nixlore.dev>
References: <567156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567156#issuecomment-6399081148
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now using `new URL()` instead of Node's legacy URL library.
