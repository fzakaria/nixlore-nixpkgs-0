From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.trivial: add boolToBit
Date: Thu, 18 Sep 2025 00:51:41 +0000
Message-ID: <443913.c3305006887@nixpkgs.nixlore.dev>
In-Reply-To: <443913@nixpkgs.nixlore.dev>
References: <443913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443913#issuecomment-3305006887
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very much against in this current form, because in bash 0 means success while 1 means failure. If we want this, the name of the function has to be unambiguous.
