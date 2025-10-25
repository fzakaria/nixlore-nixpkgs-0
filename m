From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: remove broken run-program test
Date: Sat, 25 Oct 2025 21:05:18 +0000
Message-ID: <455569.c3447768416@nixpkgs.nixlore.dev>
In-Reply-To: <455569@nixpkgs.nixlore.dev>
References: <455569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455569#issuecomment-3447768416
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Maybe this happens if some locale initialisation is done (which is likely in SBCL and not needed for the minimal three-liner nor probably for `env`?)

I'll keep trying to repro and report back if I find more.
