From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renovate: 43.214.1 -> 44.13.1
Date: Tue, 04 Aug 2026 02:22:04 +0000
Message-ID: <549005.c5173868677@nixpkgs.nixlore.dev>
In-Reply-To: <549005@nixpkgs.nixlore.dev>
References: <549005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549005#issuecomment-5173868677
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the call seems to work, the `find` line yields 'no such file or directory' anyway, so removed that too. The NixOS tests still pass.
