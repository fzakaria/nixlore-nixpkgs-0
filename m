From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: fix build in darwin sandbox
Date: Tue, 20 Oct 2026 13:39:05 +0000
Message-ID: <576185.c6292202371@nixpkgs.nixlore.dev>
In-Reply-To: <576185@nixpkgs.nixlore.dev>
References: <576185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576185#issuecomment-6292202371
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually it seems like we can narrow it down to a specific path, and if we can't patch out the need for that path at least we can get it to build with a relaxed sandbox instead of completely disabled.
