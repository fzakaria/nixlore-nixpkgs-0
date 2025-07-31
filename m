From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: use `-fmacro-prefix-map` to scrub `__FILE__` references
Date: Thu, 31 Jul 2025 18:06:50 +0000
Message-ID: <429880.c3140894559@nixpkgs.nixlore.dev>
In-Reply-To: <429880@nixpkgs.nixlore.dev>
References: <429880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429880#issuecomment-3140894559
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you keep the logic to make the path transformation reversible? These __FILE__ macros are usually there for debugging purpose, so it is valuable to avoid destroying information.
