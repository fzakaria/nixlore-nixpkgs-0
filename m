From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Node.js 22 end-of-life
Date: Fri, 06 Nov 2026 19:31:01 +0000
Message-ID: <581880.c6693579745@nixpkgs.nixlore.dev>
In-Reply-To: <581880@nixpkgs.nixlore.dev>
References: <581880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581880#issuecomment-6693579745
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re `sharkey`: I'm considering dropping this, or marking it as known insecure. Upstream hasn't cut a release in a while now, and while there aren't known sharkey-specific vulnerabilities AFAIK, their fork upstream Misskey has had rather regular releases in the meantime.
