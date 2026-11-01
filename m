From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: inherit maintainers from immich package
Date: Sun, 01 Nov 2026 21:19:31 +0000
Message-ID: <581862.c6564037988@nixpkgs.nixlore.dev>
In-Reply-To: <581862@nixpkgs.nixlore.dev>
References: <581862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581862#issuecomment-6564037988
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I agree that's better. I thought it could lead to problems if the module is imported manually and mixed with other nixpkgs versions (e.g., stable/unstable), but it doesn't really matter for this, and other modules do the same.
