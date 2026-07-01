From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 149.0.7827.200 -> 150.0.7871.46
Date: Wed, 01 Jul 2026 15:28:12 +0000
Message-ID: <537389.c4856965113@nixpkgs.nixlore.dev>
In-Reply-To: <537389@nixpkgs.nixlore.dev>
References: <537389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537389#issuecomment-4856965113
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt pointed me to `NIX_LD_USE_RESPONSE_FILE = 1` which fixes the linking issue. Thanks a lot!

Now waiting for the `aarch64-linux` build to finish on the community builder. Has been running for 45 minutes now and will probably take another 2 hours.
