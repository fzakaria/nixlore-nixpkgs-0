From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.4.4 -> 2.4.5
Date: Sun, 31 Aug 2025 14:48:38 +0000
Message-ID: <438315.c3240197241@nixpkgs.nixlore.dev>
In-Reply-To: <438315@nixpkgs.nixlore.dev>
References: <438315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438315#issuecomment-3240197241
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MisileLab I don't think `sandbox = true` is supposed to work here, I see a couple of socket permission denied errors, which suggests to me that these tests only work with `sandbox = relaxed`? (at least that's the setting I'm running with)
