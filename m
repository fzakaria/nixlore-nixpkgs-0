From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313: 3.13.5 -> 3.13.6
Date: Mon, 20 Oct 2025 19:01:55 +0000
Message-ID: <431722.c3423366338@nixpkgs.nixlore.dev>
In-Reply-To: <431722@nixpkgs.nixlore.dev>
References: <431722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431722#issuecomment-3423366338
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here, this seems to have broken this `python3.11-markdown-3.7` test:
```
FAIL: test_unclosed_comment_ (tests.test_syntax.extensions.test_md_in_html.TestDefaultwMdInHTML.test_unclosed_comment_)
```
