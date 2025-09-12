From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/modules: add suggestions to invalid option name errors
Date: Fri, 12 Sep 2025 03:55:16 +0000
Message-ID: <442263.c3283558855@nixpkgs.nixlore.dev>
In-Reply-To: <442263@nixpkgs.nixlore.dev>
References: <442263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442263#issuecomment-3283558855
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still unsure how/if to handle things that don’t match at all, but still have the lowest distance.

Maybe filter out distances that are >= `(len(name) - 1) / 2` or something?
