From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: journalctl spam
Date: Thu, 19 Feb 2026 22:43:46 +0000
Message-ID: <486164.c3930571442@nixpkgs.nixlore.dev>
In-Reply-To: <486164@nixpkgs.nixlore.dev>
References: <486164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486164#issuecomment-3930571442
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@slice Thanks for the thoughtful response. Correct me if wrong here:

Would it be an easiest to stop logging to stdout, as opposed to doing something more fine-grained? No complex logic. Beeper already logs to home, and I believe those are the logs actually used by the support team to debug, so stdout logs (journal) are effectively redundant.
