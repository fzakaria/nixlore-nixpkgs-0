From: "isaacthekind" <isaacthekind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kanidm_1_12: provisioning gets 403 setting a basic secret on a fresh database
Date: Thu, 10 Dec 2026 21:40:29 +0000
Message-ID: <600494.c7601403514@nixpkgs.nixlore.dev>
In-Reply-To: <600494@nixpkgs.nixlore.dev>
References: <600494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600494#issuecomment-7601403514
X-GitHub-Login: isaacthekind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell, kanidm-provision's patches go up to Kanidm 1.11.2, and the 1.12 patch was ported here (127003a368). The port worked on 1.12.1, but the bump to 1.12.2 brought in Kanidm's new upgrade step, which breaks it. Since the 1.12 patch exists in nixpkgs but not in kanidm-provision, this seemed like the right place to report it. My apologies if I've got that wrong; I don't mean to waste anyone's time. Happy to post the issue on kanidm-provision too if you'd prefer. Please let me know what's best, and thanks for your time.
