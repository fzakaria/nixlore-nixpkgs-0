From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux: force `i686-linux` on unsupported platforms
Date: Sun, 29 Mar 2026 00:37:57 +0000
Message-ID: <492186.r4026201356@nixpkgs.nixlore.dev>
In-Reply-To: <492186@nixpkgs.nixlore.dev>
References: <492186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492186#pullrequestreview-4026201356
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this works -- it's going to make the `crossSystem` be `i686-unknown-linux-gnu` on `aarch64-darwin`, by my mental evaluation -- but it seems super arcane. This whole package set is making a ton of assumptions about the situations under which it's eval'd.
