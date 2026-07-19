From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] various: oddball performance improvements for key functions
Date: Sun, 19 Jul 2026 00:59:11 +0000
Message-ID: <514494.c5013600010@nixpkgs.nixlore.dev>
In-Reply-To: <514494@nixpkgs.nixlore.dev>
References: <514494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514494#issuecomment-5013600010
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're looking at cpuTime, that's an incredibly volatile metric and should be ignored in almost all cases. I might close this and put up the patches that matter in more focused PRs.
