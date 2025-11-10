From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docuseal: remove in-tree yarn.lock
Date: Mon, 10 Nov 2025 00:11:10 +0000
Message-ID: <459892.c3508985630@nixpkgs.nixlore.dev>
In-Reply-To: <459892@nixpkgs.nixlore.dev>
References: <459892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459892#issuecomment-3508985630
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I just tested, and removing the patch to the yarn lockfile makes everything build (seemingly) perfectly(including running `nixosTests.docuseal-{sqlite,psql}` without any issues. What was being solved with the patch in the first place?
