From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc-unwrapped: Add meta.mainProgram
Date: Thu, 26 Feb 2026 23:39:16 +0000
Message-ID: <494502.c3969876987@nixpkgs.nixlore.dev>
In-Reply-To: <494502@nixpkgs.nixlore.dev>
References: <494502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494502#issuecomment-3969876987
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We put `meta.mainProgram` into an environment variable, so this causes a rustc rebuild.On Feb 26, 2026, at 6:15 PM, Sandro ***@***.***> wrote:﻿SuperSandro2000 left a comment (NixOS/nixpkgs#494502)
I wonder why that is a mass rebuild 🤔 do we serialise meta somewhere?

—Reply to this email directly, view it on GitHub, or unsubscribe.You are receiving this because your review was requested.Message ID: ***@***.***>
