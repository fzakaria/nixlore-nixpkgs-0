From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-25.05] firefox-{beta,devedition}-unwrapped: 141.0b9 -> 142.0b3
Date: Tue, 29 Jul 2025 16:25:18 +0000
Message-ID: <428609.c3133231636@nixpkgs.nixlore.dev>
In-Reply-To: <428609@nixpkgs.nixlore.dev>
References: <428609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428609#issuecomment-3133231636
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks Darwin. It's not clear why we have to disable the patch that adjusts SDK requirements for 142+. Could you please clarify? Does it fail to apply? (If so, we could make a different patch for 142+ to mimic the one for <142.)
