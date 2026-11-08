From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blink-qt: use cacert bundle instead of vendored CA bundle
Date: Sun, 08 Nov 2026 03:20:09 +0000
Message-ID: <577808.r5816356412@nixpkgs.nixlore.dev>
In-Reply-To: <577808@nixpkgs.nixlore.dev>
References: <577808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577808#pullrequestreview-5816356412
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't a good fix: certificates should be read from the system rather than from a package.
