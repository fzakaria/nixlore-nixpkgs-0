From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.oxygen: oxygen-demo5 crashes
Date: Thu, 13 Aug 2026 19:55:35 +0000
Message-ID: <552327.c5285694754@nixpkgs.nixlore.dev>
In-Reply-To: <552327@nixpkgs.nixlore.dev>
References: <552327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552327#issuecomment-5285694754
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the crash itself, it's qt5ct indeed, I sent a MR with a fix (https://www.opencode.net/trialuser/qt6ct/-/merge_requests/11) but upstream seems to be not really active (it already has a bunch of my MRs open with no review...) so not sure whether it will be fixed any time soon upstream.
