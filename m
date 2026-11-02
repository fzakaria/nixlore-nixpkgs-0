From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Mon, 02 Nov 2026 21:38:04 +0000
Message-ID: <577286.c6589098839@nixpkgs.nixlore.dev>
In-Reply-To: <577286@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#issuecomment-6589098839
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the fetch-deepfilternet.mjs FOD could also be completely skipped and replaced with a simple copy and a pkgs.fetchzip

I initially suggested this as upstream kept changing/moving around the fetching logic, and this way we are 'guaranteed' to stay in sync with them. Might not be as relevant anymore :)
