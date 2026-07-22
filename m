From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: fix eval on unsupported systems
Date: Wed, 22 Jul 2026 13:03:29 +0000
Message-ID: <542642.c5046091534@nixpkgs.nixlore.dev>
In-Reply-To: <542642@nixpkgs.nixlore.dev>
References: <542642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542642#issuecomment-5046091534
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix for ngrok looks good to me. I have also implemented an alternative where the platforms is determined by the supported sources directly (switching from versions.json to a sources attribute): https://github.com/NixOS/nixpkgs/pull/544548
