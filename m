From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git.hq.sig7.se blocks connections due to overly strict rate limits
Date: Wed, 19 Nov 2025 10:42:06 +0000
Message-ID: <463147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463147
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the pkgs I maintain was failing on hydra with a "Failed to connect to" message, but my local machine was able to clone their repo just fine, so I contacted upstream.
They explained that their firewall had most likely blocked hydra, because it was over-using their resources.
Here's a link explaining why they blocked github actions, for the same reason: https://git.hq.sig7.se/github-actions-checkout.txt

Is there anything we can do about hydra's over-use?

Not sure who the correct persons to talk with are, so I'm pinging the people who've worked on the hydra pkg recently, plus the ci team:
@Mindavi @zowoq @SuperSandro2000 @NixOS/nixpkgs-ci

---
GitHub: https://github.com/NixOS/nixpkgs/issues/463147
