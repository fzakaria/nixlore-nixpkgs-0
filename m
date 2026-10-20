From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] treewide: install nushell completions
Date: Tue, 20 Oct 2026 21:05:32 +0000
Message-ID: <575942.c6301471152@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942#issuecomment-6301471152
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think its fine to keep this as one pr, just source the corresponding shell completions in your config if you really need the completions now

not sure how nushell works but with fish you can just pipe stuff into `source`, e.g. for asdf
```fish
asdf completion fish | source
```
would do the thing
