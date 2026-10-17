From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ruby_3_3: end of life
Date: Sat, 17 Oct 2026 13:49:19 +0000
Message-ID: <575271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575271
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't able to pin point the maintainers of the ruby packages, so I will ping some contributors based on commit log: @robbevp @mfukuba @kirillrdy

According to https://endoflife.date/ruby, Ruby 3.3 will go EOL in March next year, meaning it won't be supported for the whole lifetime of NixOS 26.11. See #567960

From what I can tell there are still some consumers of it in nixpkgs, most notably GitLab (👋 @gabyx @krav @leona-ya @talyz @yayayayaka)

As breaking changes will be restricted in 2026/10/26, we should look into dropping `ruby_3_3` until then.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/575271
