From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidtime-desktop: 0.0.42 -> 0.1.0
Date: Thu, 09 Apr 2026 11:38:12 +0000
Message-ID: <505399.c4213864409@nixpkgs.nixlore.dev>
In-Reply-To: <505399@nixpkgs.nixlore.dev>
References: <505399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505399#issuecomment-4213864409
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I digged a bit deeper and think that this error is some ABI incompatibility. solidtime-desktop uses electron 38 which is EOL. Might be releated. I openend a ticket at solidtime-desktop about the electron update (https://github.com/solidtime-io/solidtime-desktop/issues/100).
