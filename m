From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-continuwuity: 0.5.4 -> 0.5.5
Date: Mon, 16 Feb 2026 00:09:57 +0000
Message-ID: <490830.c3905649605@nixpkgs.nixlore.dev>
In-Reply-To: <490830@nixpkgs.nixlore.dev>
References: <490830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490830#issuecomment-3905649605
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuwuity v0.5.5 finally got released again, the tests pass again as well.

As per ~~[my commit](https://github.com/25huizengek1/nixpkgs/commit/ddffa68b54e8d81b9712b1175c2c9200088c8d68)~~ **[my reworded commit](https://github.com/25huizengek1/nixpkgs/commit/1c2761e1dec8f02be1b64c3237511265824def3a)**:

The new out-of-box experience in continuwuity is such that you have to either
create a first (admin) user manually using `conduit --execute "users create
<name>"`, or using the temporary registration token that appears in the logs.

This needs to happen regardless of whether the server is open to registration
or if there is a pre-shared registration token. This commit makes it so that
the initial `alice` user is created in advance by the server itself. This
does not influence the quality of the nixos test in my opinion.
