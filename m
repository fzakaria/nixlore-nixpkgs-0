From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-runner: 12.13.2 -> 13.1.0
Date: Mon, 31 Aug 2026 17:05:47 +0000
Message-ID: <558473.c5481723610@nixpkgs.nixlore.dev>
In-Reply-To: <558473@nixpkgs.nixlore.dev>
References: <558473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558473#issuecomment-5481723610
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Open to discuss, but I feel like we probably want to backport this despite the breaking changes. If we don't backport this, users will eventually face incompatibilities with newer GitHub (or Forgejo) Actions, like we had in the past.
