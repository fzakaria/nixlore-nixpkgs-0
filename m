From: "jpalharini" <jpalharini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimme-aws-creds: pin okta version
Date: Fri, 10 Jul 2026 19:37:51 +0000
Message-ID: <494062.c4938864033@nixpkgs.nixlore.dev>
In-Reply-To: <494062@nixpkgs.nixlore.dev>
References: <494062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494062#issuecomment-4938864033
X-GitHub-Login: jpalharini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed, I've split this into the okta_2 approach: #540481 adds `python313Packages.okta_2` pinned at 2.9.13, and #540482 switches gimme-aws-creds to it. @jbgosselin @FliegendeWurst
