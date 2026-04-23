From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vncdotool: 1.2.0 -> 1.3.0
Date: Thu, 23 Apr 2026 21:03:59 +0000
Message-ID: <512872.r4165956396@nixpkgs.nixlore.dev>
In-Reply-To: <512872@nixpkgs.nixlore.dev>
References: <512872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512872#pullrequestreview-4165956396
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs! 🌟

Unfortunately vncdo doesn't build with these changes. Looks like some tests will need to be disabled as they try to connect to the internet (github.com, specifically).
