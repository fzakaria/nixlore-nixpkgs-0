From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPnpmDeps: fetcherVersion 3 hash is not consistent on github actions runners
Date: Mon, 26 Jan 2026 13:39:06 +0000
Message-ID: <484013.c3799663622@nixpkgs.nixlore.dev>
In-Reply-To: <484013@nixpkgs.nixlore.dev>
References: <484013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484013#issuecomment-3799663622
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report! I'll try to reproduce it later when I'll have more time.

To debug GHA, I found the `owenthereal/action-upterm@v1` action useful that opens an SSH session on the runner's machine where you can execute commands. Can you check how does the `book-metadata-api.pnpmDeps` artifact look like on the runner, how does it differ from the one that you build on your machine? Maybe getting the system metadata there could be also helpful.
