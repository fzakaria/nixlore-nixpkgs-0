From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] planetblupi: init at 1.16.0-beta1
Date: Mon, 23 Nov 2026 22:35:21 +0000
Message-ID: <583741.r6030603839@nixpkgs.nixlore.dev>
In-Reply-To: <583741@nixpkgs.nixlore.dev>
References: <583741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583741#pullrequestreview-6030603839
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking at the darwin failure, it seems like it will need a small patch in sdl-kitchensink (fixed upstream after 1.0.13) and argagg needs darwin support (it never built on darwin since its init, so idk what is needed there). Failure is unrelated to this PR, I might take a look into it later if no one else does first.

Tested on x86_64-linux and it builds and runs as expected. LGTM!

Reviewed-by: iedame <iedame@users.noreply.github.com>
