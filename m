From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] awscli: 1.44.21 -> 1.45.56
Date: Wed, 29 Jul 2026 23:28:23 +0000
Message-ID: <547241.c5124431790@nixpkgs.nixlore.dev>
In-Reply-To: <547241@nixpkgs.nixlore.dev>
References: <547241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547241#issuecomment-5124431790
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NickCao can I remove those tags that were added?

These tags are intended, since libraries like botocore are depended upon (directly or indirectly) by many packages, this PR indeed cause that many rebuilds, that's also the reason why it should target staging.
