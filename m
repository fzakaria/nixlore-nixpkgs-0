From: "me-it-is" <me-it-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: fix gpu acceleration
Date: Thu, 04 Sep 2025 00:01:04 +0000
Message-ID: <439068.c3251165690@nixpkgs.nixlore.dev>
In-Reply-To: <439068@nixpkgs.nixlore.dev>
References: <439068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439068#issuecomment-3251165690
X-GitHub-Login: me-it-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one other issue i just noticed is even though its no longer failing to get the library it still fails to get the EGL display and im not sure why
```
105082.070 WebContent(515906): Failed to get EGL display
105082.070 WebContent(515906): Failed to get EGL display
105082.071 WebContent(515906): (js warn) "WARNING: Falling back to CPU-only rendering. WebGL support not detected."
```
