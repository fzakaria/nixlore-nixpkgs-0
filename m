From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: 0.4.52 -> 0.5.0
Date: Wed, 10 Dec 2025 16:41:31 +0000
Message-ID: <462777.c3637993347@nixpkgs.nixlore.dev>
In-Reply-To: <462777@nixpkgs.nixlore.dev>
References: <462777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462777#issuecomment-3637993347
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since at least the mermaid plugin is currently out of sync with the `mdbook` version, it would be good to move this forward.

I've opened https://github.com/NixOS/nixpkgs/pull/467009 including patches, for now, because iiuc the Nix team is about to make releases.

I saw that the Lix patches also haven't quite made it into Nixpkgs yet.

If it's useful, here's what I got:
```console
$ nix-build -A lix
[...]
--- stderr ---
 INFO Book building has started
python3: can't open file '/build/source/doc/manual/doc/manual/substitute.py': [Errno 2] No such file or directory
jq: Could not open doc/manual/anchors.jq: No such file or directory
 WARN Error writing the RenderContext to the backend, Broken pipe (os error 32)
ERROR The "anchors" preprocessor exited unsuccessfully with exit status: 2 status

ninja: build stopped: subcommand failed.
error: Cannot build '/nix/store/a0zbgkbhb7gripzdkgn79kbgdx7qz45m-lix-2.93.3.drv'
```

It seems practical to move the conversation to https://github.com/NixOS/nixpkgs/pull/467009
