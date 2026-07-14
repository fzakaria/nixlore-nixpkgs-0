From: "diwangs" <diwangs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Tue, 14 Jul 2026 10:31:21 +0000
Message-ID: <537215.c4968187191@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-4968187191
X-GitHub-Login: diwangs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minegameYTB After some research, it seems like the integrity flag is more benign that I thought. It is only supported on macOS (>= v16.0.0) and Windows (>= v30.0.0) and *not* Linux (see [docs](https://www.electronjs.org/docs/latest/tutorial/asar-integrity)). Perhaps due to the fact that Linux binaries don't really have a runtime signature verification system the way macOS app does with Apple signature :smile:
