From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: fix CJK fonts by default
Date: Sun, 15 Feb 2026 01:11:09 +0000
Message-ID: <490243.c3902958365@nixpkgs.nixlore.dev>
In-Reply-To: <490243@nixpkgs.nixlore.dev>
References: <490243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490243#issuecomment-3902958365
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just moved `fontsConf` from a let binding to an attribute, in order to allow it (and its arguments) to be overridden by users.
