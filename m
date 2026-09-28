From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 26.9.0 -> 26.9.1
Date: Mon, 28 Sep 2026 03:46:43 +0000
Message-ID: <567722.c5862967308@nixpkgs.nixlore.dev>
In-Reply-To: <567722@nixpkgs.nixlore.dev>
References: <567722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567722#issuecomment-5862967308
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, AFAIK somewhat based on conversations with Bart, it's not possible to backport a patch for just this fix, though. So, stable will need to bump to 26.9.1, despite it being breaking due to removing LDAP.
