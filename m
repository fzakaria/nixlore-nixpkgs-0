From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.curl-cffi: pin python-websockets at 12.0 and disable problematic tests
Date: Sun, 09 Nov 2025 03:11:44 +0000
Message-ID: <458241.c3507469857@nixpkgs.nixlore.dev>
In-Reply-To: <458241@nixpkgs.nixlore.dev>
References: <458241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458241#issuecomment-3507469857
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3\. **Pinned python3Packages.websocket to 12.0** Upstream requires it due to api changes in 13 and later

https://github.com/lexiforest/curl_cffi/commit/81ec4997493421ad9f5e337f53b9eae9ff4714de suggests a more recent version should also work.
