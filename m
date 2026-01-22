From: "aster-void" <aster-void@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: use native distribution
Date: Thu, 22 Jan 2026 12:01:46 +0000
Message-ID: <482591.c3784028553@nixpkgs.nixlore.dev>
In-Reply-To: <482591@nixpkgs.nixlore.dev>
References: <482591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482591#issuecomment-3784028553
X-GitHub-Login: aster-void
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xiaoxiangmoe unless there's a specific reason to keep it, I think it should be either removed or at least make the npm package opt-in (rather than the bin version being opt-in), because anthropic has marked npm installation as deprecated in docs and hides it from quickstart
- https://code.claude.com/docs/en/overview
- https://code.claude.com/docs/en/setup#npm-installation-deprecated
