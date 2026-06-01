From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.9.8 -> 0.4.9.9
Date: Mon, 01 Jun 2026 19:03:45 +0000
Message-ID: <526810.c4595618975@nixpkgs.nixlore.dev>
In-Reply-To: <526810@nixpkgs.nixlore.dev>
References: <526810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526810#issuecomment-4595618975
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes it's sandbox enabled. Let me know if it should be disabled?

Please test that, if it's not too inconvenient. I'm not 100% sure given that I don't use Darwin, but I *think* Hydra builds without the sandbox. If that passes, I don't think we need to be concerned (and maybe can disable that one test on Darwin? hard to know without further details on the failure).
