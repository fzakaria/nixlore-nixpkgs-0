From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncompress: fix build against gcc 15
Date: Sat, 15 Nov 2025 13:24:50 +0000
Message-ID: <442638.r3468069536@nixpkgs.nixlore.dev>
In-Reply-To: <442638@nixpkgs.nixlore.dev>
References: <442638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442638#pullrequestreview-3468069536
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Calling functions via a differently typed pointer is technically UB though it will likely work correctly. IMO a better fix is to apply https://github.com/vapier/ncompress/pull/40.
