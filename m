From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mobilizon: fix permissions on /var/lib/mobilizon/uploads folder
Date: Sun, 15 Feb 2026 15:25:29 +0000
Message-ID: <490247.c3904677412@nixpkgs.nixlore.dev>
In-Reply-To: <490247@nixpkgs.nixlore.dev>
References: <490247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490247#issuecomment-3904677412
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a test to verify the directory owner is set up correctly. The test expectedly fails without the fixed Mobilizon derivation.

I've also done more research on the root cause and rephrased the description accordingly.
