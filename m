From: "moy" <moy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] auto-multiple-choice: fix dependencies and $TEXINPUTS
Date: Thu, 08 Jan 2026 21:06:54 +0000
Message-ID: <476948.c3725804913@nixpkgs.nixlore.dev>
In-Reply-To: <476948@nixpkgs.nixlore.dev>
References: <476948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476948#issuecomment-3725804913
X-GitHub-Login: moy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I integrated the suggestion to use `perl.withPackages`, and added
- a $TEXINPUT fix
- missing dependencies for email-sending

I believe the PR is ready for merging, now.
