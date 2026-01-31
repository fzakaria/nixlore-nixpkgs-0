From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utf8cpp: 4.0.8 -> 4.0.9
Date: Sat, 31 Jan 2026 16:30:06 +0000
Message-ID: <474944.r3732983117@nixpkgs.nixlore.dev>
In-Reply-To: <474944@nixpkgs.nixlore.dev>
References: <474944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474944#pullrequestreview-3732983117
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Summary of utf8cpp by looking through the upstream commits for 4.0.8 → 4.0.9:
- b7679e6: Fix UTF_CPP_STATIC_ASSERT for C++ 98
- 961e7a3: Another attempt at UTF_CPP_STATIC_ASSERT for C++ 98/03
- 7079562: Removed static assert for C++98/03

Essentially just C++98/03 compatibility fixes for static asserts.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
