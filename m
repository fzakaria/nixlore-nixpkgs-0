From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/generic: Test that ikconfig == configfile
Date: Sun, 24 Aug 2025 12:13:27 +0000
Message-ID: <436442.c3218062140@nixpkgs.nixlore.dev>
In-Reply-To: <436442@nixpkgs.nixlore.dev>
References: <436442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436442#issuecomment-3218062140
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure `syncconfig` is load bearing. We *could* insert a check to make sure `.config` has no changes but I feel it might be too much.
