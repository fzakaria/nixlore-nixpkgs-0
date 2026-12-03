From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: 1.3.2 -> 1.4.0
Date: Thu, 03 Dec 2026 05:33:21 +0000
Message-ID: <596128.c7368864686@nixpkgs.nixlore.dev>
In-Reply-To: <596128@nixpkgs.nixlore.dev>
References: <596128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596128#issuecomment-7368864686
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tl;dr you can't. You need to generate new identities and start using them instead.

Bad wording from my part. I was talking about the secrets themselves. New PQ keys should be generated, the secrets themselves should be rotated (new values generated), and then the classical recipients should be switched for PQ recipients and re-run the command to re-encrypt them to the new recipients. The page says as much, in a more terse manner, but doesn't really give a step-by-step on how to do that.
