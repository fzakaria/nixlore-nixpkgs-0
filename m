From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-web: regenerate lockfile, use ruby_3_4
Date: Mon, 01 Dec 2025 15:57:52 +0000
Message-ID: <466681.r3525770119@nixpkgs.nixlore.dev>
In-Reply-To: <466681@nixpkgs.nixlore.dev>
References: <466681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466681#pullrequestreview-3525770119
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There's no need for an `.override`, you can pass `ruby = ruby_3_4;` in the argument set.
