From: "223740" <223740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: gcc
Date: Wed, 20 Aug 2025 06:51:50 +0000
Message-ID: <435070.c3204429450@nixpkgs.nixlore.dev>
In-Reply-To: <435070@nixpkgs.nixlore.dev>
References: <435070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435070#issuecomment-3204429450
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t think Objective‐C is much different from e.g. C++ here. (Except that GCC’s C++ frontend is pretty good and its Objective‐C frontend is terrible; it does not support many basic Objective‐C 2.0 features. Frankly, we could probably turn it off on Darwin with no meaningful penalty.)

I second that: I would actually say there is even less reason to enable it on darwin than on linux, given the fact that on darwin clang is the default and it has a pretty decent Objective C compiler, but that is just my two cents.
