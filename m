From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add rfc42 settings option
Date: Tue, 30 Jun 2026 21:48:45 +0000
Message-ID: <444920.r4604321210@nixpkgs.nixlore.dev>
In-Reply-To: <444920@nixpkgs.nixlore.dev>
References: <444920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444920#pullrequestreview-4604321210
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

👎 nginx config is absolutely sensitive to ordering and has funny things like `if`-blocks and so far every attempt to squeeze things like this into rfc42 were horrible.

I reject the idea to have two config generators for the same module, that will be a pain to maintain.
