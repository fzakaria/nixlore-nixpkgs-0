From: "LambdaP" <LambdaP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zotero: crashes while indexing stored HTML attachments
Date: Tue, 08 Sep 2026 14:54:58 +0000
Message-ID: <561292.c5587135342@nixpkgs.nixlore.dev>
In-Reply-To: <561292@nixpkgs.nixlore.dev>
References: <561292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561292#issuecomment-5587135342
X-GitHub-Login: LambdaP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I tested #556757 both at its head revision and as currently merged with master.
- The PR head builds Zotero 10.0.1 with Firefox ESR 140.14. It successfully indexed the minimized attachment and remained running for 60 seconds.
- GitHub’s current merge result, commit 5275a88c4e52e77a1ed2a4d4c0d20bd22b603009, builds Zotero 10.0.1 with Firefox ESR 140.15. It reproduced the crash after approximately 10 seconds with exit status 139 and the same blob/IPDL error.

Therefore, updating Zotero to 10.0.1 alone does not fix the bug. The determining variable in this comparison is Firefox ESR 140.14 versus 140.15.

(Codex and GPT-5.6 Sol used again in investigating the bug)
