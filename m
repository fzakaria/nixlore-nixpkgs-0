From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/goatcounter: add automigrate flag by default
Date: Tue, 03 Mar 2026 04:49:19 +0000
Message-ID: <482854.c3988645788@nixpkgs.nixlore.dev>
In-Reply-To: <482854@nixpkgs.nixlore.dev>
References: <482854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482854#issuecomment-3988645788
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Adding a config option for whether or not to automigrate (I don't understand why anyone would want to disable this, though).

What happens during downgrade? Does it gracefully migrate back? Does anything major break?

I have to semi-regularly (once or twice per year) roll back to previous generation because something in new build caused issue at runtime, hence the question.

Thank you for opening this regardless, other than this one question, LGTM.
