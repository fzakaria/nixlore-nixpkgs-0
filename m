From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Fri, 23 Jan 2026 16:03:54 +0000
Message-ID: <473079.c3790972598@nixpkgs.nixlore.dev>
In-Reply-To: <473079@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#issuecomment-3790972598
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jian-lin 
For the case when you review the code again, I get rid of pygit2 dependency. It is way cheaper to just use Git program.

Further I have rearranged the code to not rely on global structures. It was surprisingly cleaner than I expected!
