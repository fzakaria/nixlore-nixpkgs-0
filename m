From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] Deprecation warnings for maintainerless leaf packages
Date: Fri, 12 Jun 2026 23:23:09 +0000
Message-ID: <531180.c4696416452@nixpkgs.nixlore.dev>
In-Reply-To: <531180@nixpkgs.nixlore.dev>
References: <531180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531180#issuecomment-4696416452
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before further progress on this, can you please review
https://github.com/NixOS/nixpkgs/pull/519600? I also see several performance pitfalls in this PR. Depending on outputsMeta will require forcing the value of the generated meta, which is very bad for performance.
