From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Tue, 13 Jan 2026 12:23:29 +0000
Message-ID: <473846.c3744035649@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3744035649
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gaelj sorry!! It also failed for me in the same spot. I think there was a deadlock caused by large log output of that derivation.  I've pushed a fix which seems to fix that error. But, I think the --false-positive flag is still wrong. I have another fix for that and am rerunning the bot.
