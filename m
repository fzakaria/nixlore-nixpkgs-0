From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: don't make machine-learning require postgresql
Date: Mon, 26 Oct 2026 11:24:10 +0000
Message-ID: <579091.c6414825099@nixpkgs.nixlore.dev>
In-Reply-To: <579091@nixpkgs.nixlore.dev>
References: <579091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579091#issuecomment-6414825099
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 @caniko, what you say about 1a244577826a? @Scrumplex introduced this behavior with the following reason:

> Without this dependency, we may run into a race condition, especially in our tests.
