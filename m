From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: 4.2.0 -> 4.2.1
Date: Fri, 30 Oct 2026 17:16:59 +0000
Message-ID: <580917.c6528847222@nixpkgs.nixlore.dev>
In-Reply-To: <580917@nixpkgs.nixlore.dev>
References: <580917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580917#issuecomment-6528847222
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update appears to be largely security updates. I'm not seeing any explicit discussion of the severity of the vulnerabilities, but from a brief look I would guess they are along the lines of local privilege escalation.

Should probably also be backported to 26.05.

I cannot merge this myself, as I am not a committer.
