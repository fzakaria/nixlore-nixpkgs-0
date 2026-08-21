From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban: "sshd-filter" is outdated, which triggers (wrong) warning in "aggressive" mode
Date: Fri, 21 Aug 2026 16:21:01 +0000
Message-ID: <478454.c5372449447@nixpkgs.nixlore.dev>
In-Reply-To: <478454@nixpkgs.nixlore.dev>
References: <478454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478454#issuecomment-5372449447
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it is urgend you can use the fail2ban version from nixos-unstable by setting `services.fail2ban.package`, but if you dont want to do that im fine with waiting until you have upgraded once 26.11 has been released.
