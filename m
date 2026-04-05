From: "rcambrj" <rcambrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lmstudio
Date: Sun, 05 Apr 2026 15:43:14 +0000
Message-ID: <503315.c4189079613@nixpkgs.nixlore.dev>
In-Reply-To: <503315@nixpkgs.nixlore.dev>
References: <503315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503315#issuecomment-4189079613
X-GitHub-Login: rcambrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to try lmstudio, so I had qwen fix this problem and it came up with [this commit](https://github.com/rcambrj/nix-macbook/commit/1fd95170d9cf16f8f771736f53efd2c6f536b072). I promptly abandoned the approach of an lmstudio launchd service controlled via nix, so I'm no longer consuming it, but I can confirm that it builds and that it starts up with this fix 🙂
