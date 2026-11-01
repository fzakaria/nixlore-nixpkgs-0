From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sun, 01 Nov 2026 20:56:42 +0000
Message-ID: <581583.c6563772986@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#issuecomment-6563772986
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force-pushing is fine, but 50 packages at once is a little too much. Around 10 packages per PR is a batch size someone can actually review and properly test in one sitting, though obviously, everyone has their own bandwidth. 

Since there's a tracking issue, it's perfectly fine to split this up and just link the smaller PRs back to it. I've opened tracking issues with hundreds of packages that were resolved through individual PRs, so this workflow is completely normal.

If you can't be bothered to start multiple PRs, why not add your findings into the tracking issue so others can help? This approach works well.
