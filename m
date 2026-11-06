From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 0.8.0 -> 0.9.0
Date: Fri, 06 Nov 2026 13:34:48 +0000
Message-ID: <583290.c6686073513@nixpkgs.nixlore.dev>
In-Reply-To: <583290@nixpkgs.nixlore.dev>
References: <583290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583290#issuecomment-6686073513
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I have had great success with moving big and expensive tests to `passthru.tests.<many derivations>` for Tailscale. I recommend that approach.
