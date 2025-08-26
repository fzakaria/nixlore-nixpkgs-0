From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Tue, 26 Aug 2025 20:43:56 +0000
Message-ID: <437208.c3225673531@nixpkgs.nixlore.dev>
In-Reply-To: <437208@nixpkgs.nixlore.dev>
References: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3225673531
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well… I think it’s fuzzy and depends on what you mean by “rule” :) I’d say the rubric is “over 500 → consider `staging`, over 1000 → definitely `staging` unless you know what you are doing”, where in the kernel/NixOS tests case we hopefully know what we are doing.
