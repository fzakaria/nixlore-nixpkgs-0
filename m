From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] logseq_2: init at 2.0.2
Date: Mon, 15 Jun 2026 00:13:17 +0000
Message-ID: <516682.c4703533869@nixpkgs.nixlore.dev>
In-Reply-To: <516682@nixpkgs.nixlore.dev>
References: <516682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516682#issuecomment-4703533869
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we have a stable branch that has the OG version still, I cannot just bump to 2.0 on there, since that's a breaking change.
But yeah, probably better to have the OG stay around on unstable as well.
I'll se what I can do.

Sadly upstream hasn't responded to my requests to have OG be patched to work with electron 40+. (They just updated the used electron, but didn't fix the actual breakage)
