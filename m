From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban: "sshd-filter" is outdated, which triggers (wrong) warning in "aggressive" mode
Date: Wed, 19 Aug 2026 20:15:01 +0000
Message-ID: <478454.c5347485228@nixpkgs.nixlore.dev>
In-Reply-To: <478454@nixpkgs.nixlore.dev>
References: <478454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478454#issuecomment-5347485228
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating fail2ban to 1.1.1 I tested your log entries using `fail2ban-regex <file containing your log entries> "sshd[mode=aggressive]`, which successfully matched the first line.

Can you check if this fixes your problem and if this is the case close this issue?
