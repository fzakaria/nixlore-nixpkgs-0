From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aider 0.86.2 Remote Code Execution via .aider.conf.yml
Date: Wed, 16 Sep 2026 13:02:15 +0000
Message-ID: <560177.c5697873999@nixpkgs.nixlore.dev>
In-Reply-To: <560177@nixpkgs.nixlore.dev>
References: <560177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560177#issuecomment-5697873999
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vulnerability does seem to be valid, but Aider doesn't appear to be actively maintained anymore.

I noticed there are two community fixes, but both are functional changes rather than simple fixes, so I'm not quite sure how we should handle this in the nixpkgs.

If anyone cares about this issue, I can go ahead and pick the simpler fix.
