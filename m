From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textual: Use explicit tree-sitter language dependencies
Date: Sat, 13 Dec 2025 12:47:49 +0000
Message-ID: <470024.c3649381471@nixpkgs.nixlore.dev>
In-Reply-To: <470024@nixpkgs.nixlore.dev>
References: <470024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470024#issuecomment-3649381471
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Can you clarify what is broken or give an example on how to test it? I tried writing some sql in `harlequin` and syntax highlighting works there (though it uses `tree-sitter-sql`, if I remove that and only keep `tree-sitter-languages`, it fails with "LanguageDoesNotExist: tree-sitter is available, but no built-in or user-registered language called 'sql'.").~~
Never mind, I see `python3Packages.tree-sitter-languages` is broken.

Not a blocker, but we don't have all optional dependencies, and we have some that are not listed in https://github.com/Textualize/textual/blob/v6.8.0/pyproject.toml#L78-L95.
