From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tenacity: 1.3.4 -> 1.3.5
Date: Mon, 06 Jul 2026 18:17:42 +0000
Message-ID: <538957.c4896188918@nixpkgs.nixlore.dev>
In-Reply-To: <538957@nixpkgs.nixlore.dev>
References: <538957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538957#issuecomment-4896188918
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, I tried building with and without the patch and also using xwWidgets 3.3 and building succeeded but the program failed on launch with:
```
Unhandled standard exception of type "St9bad_alloc" with message "std::bad_alloc"; terminating the application.
```
