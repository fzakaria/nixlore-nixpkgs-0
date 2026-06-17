From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: move some hooks to pkgs/by-name
Date: Wed, 17 Jun 2026 19:44:10 +0000
Message-ID: <532125.c4734542807@nixpkgs.nixlore.dev>
In-Reply-To: <532125@nixpkgs.nixlore.dev>
References: <532125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532125#issuecomment-4734542807
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be against making a package set for hooks. What I find most ergonomic is making a passthru derivation named "hook" so that (for instance) the `ant` hook is `ant.hook`.
