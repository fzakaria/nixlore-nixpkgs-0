From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: 3.5.2 -> 4.0.0
Date: Fri, 24 Jul 2026 13:46:36 +0000
Message-ID: <545164.r4773737827@nixpkgs.nixlore.dev>
In-Reply-To: <545164@nixpkgs.nixlore.dev>
References: <545164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545164#pullrequestreview-4773737827
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is working for me. I see the disabled image fetching during building only results in remote image fetches at runtime so there should be no broken functionality. I wish image fetching during a build could be disabled more robustly but when I briefly toyed with setting the `BRUNO_REMOTE_IMAGE_DOMAINS` (that may not be the exact name, I'm writing this from memory now) it did not stop the build from failing to fetch so what you've got here is better in that it actually works.

Reviewed-by: mattpolzin <mattpolzin@users.noreply.github.com>
