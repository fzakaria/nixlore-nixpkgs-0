From: "Bestest-Coder" <Bestest-Coder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender: executable pointed to by bpy.app.binary_path cannot access numpy/requests/etc
Date: Thu, 10 Dec 2026 00:54:08 +0000
Message-ID: <421080.c7571048770@nixpkgs.nixlore.dev>
In-Reply-To: <421080@nixpkgs.nixlore.dev>
References: <421080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421080#issuecomment-7571048770
X-GitHub-Login: Bestest-Coder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210005408.6Z6CCgdEWnl6lcxuZTfUH6SqLjZ47YfFnSL-ohEZqHU@z>

I can confirm this still exists on nixpkgs 26.11 (although I am on unstable) and blender 5.2.3, as this error happens with some addons. I am not very knowledgeable on how the wrappers work, so maybe there is a way to ensure the `PYTHONPATH` gets passed to subprocesses
