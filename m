From: "elliotberman" <elliotberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textual: Use explicit tree-sitter language dependencies
Date: Sat, 13 Dec 2025 16:02:45 +0000
Message-ID: <470024.c3649569587@nixpkgs.nixlore.dev>
In-Reply-To: <470024@nixpkgs.nixlore.dev>
References: <470024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470024#issuecomment-3649569587
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not a blocker, but we don't have all optional dependencies, and we have some that are not listed in https://github.com/Textualize/textual/blob/v6.8.0/pyproject.toml#L78-L95.

Agreed. I think Textual added a bunch of common languages to get a nice out-of-box experience. I chose to add all the python modules for tree-sitter languages nixpkgs currently supports. I didn't want to add new packages without anyone really needing them (quickly become stale!), since I personally cared about Markdown, SQL, and YAML support.

---

Would it be possible to get this backported to 25.11 too? I don't have permission to add the tags.
