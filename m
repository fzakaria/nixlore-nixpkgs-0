From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] solaar: add libnotify dependency
Date: Fri, 16 Oct 2026 14:57:47 +0000
Message-ID: <573782.c6218246859@nixpkgs.nixlore.dev>
In-Reply-To: <573782@nixpkgs.nixlore.dev>
References: <573782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573782#issuecomment-6218246859
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build; it appears to be because stable only has Solaar v1.1.19, in contrast to the v1.1.20 which we have on unstable and has sufficient mocking for the notification tests to pass.
