From: "Bricklou" <Bricklou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 141.0.3537.99 -> 142.0.3595.53
Date: Fri, 31 Oct 2025 18:55:30 +0000
Message-ID: <457310.c3474484568@nixpkgs.nixlore.dev>
In-Reply-To: <457310@nixpkgs.nixlore.dev>
References: <457310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457310#issuecomment-3474484568
X-GitHub-Login: Bricklou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am unable to reproduce, can you give more details? Do you use work account sync?

I just retried after putting my computer to sleep, and it now works without any issue. :thinking: 
Obviously, i can't reproduce any more.

Just to give more context, i have the habit to run my tests either with my normal user data dir, or with `--user-data-dir$(mktemp -d)`, and both crashed with the same error.
