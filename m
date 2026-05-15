From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicale: allow setting the user on service.radicale
Date: Fri, 15 May 2026 18:14:19 +0000
Message-ID: <468049.r4300330721@nixpkgs.nixlore.dev>
In-Reply-To: <468049@nixpkgs.nixlore.dev>
References: <468049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468049#pullrequestreview-4300330721
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why? People can use `mkForce`.
This also makes it unnecessarily hard to eventually switch to `DynamicUser`.
