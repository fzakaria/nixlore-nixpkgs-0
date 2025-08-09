From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: packaging cleanup
Date: Sat, 09 Aug 2025 21:14:49 +0000
Message-ID: <432010.c3172103258@nixpkgs.nixlore.dev>
In-Reply-To: <432010@nixpkgs.nixlore.dev>
References: <432010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432010#issuecomment-3172103258
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I think the cfn-lint problem is just that the package has a dependency on the system date. I've raised that as #432354, and I'm mildly annoyed at myself for taking this long to work out what was going on.

Anyway, with that explained, this LGTM!
