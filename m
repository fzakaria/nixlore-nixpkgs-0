From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Thu, 26 Mar 2026 17:07:55 +0000
Message-ID: <492341.r4015864058@nixpkgs.nixlore.dev>
In-Reply-To: <492341@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#pullrequestreview-4015864058
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think we are good now.

Just note that a19cef42e9f1fcd1dfd2a7f8a3c33378b2a8d2dc reads
`cliairplay: init at 0-unstable-2025-12-30` while it should say
`cliairplay: init at 0.2-unstable-2025-12-30` since you implemented https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2941223493.

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
