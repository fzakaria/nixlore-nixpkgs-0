From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "signal-desktop: deprecate commandLineArgs override"
Date: Thu, 16 Apr 2026 17:19:08 +0000
Message-ID: <510420.c4262053118@nixpkgs.nixlore.dev>
In-Reply-To: <510420@nixpkgs.nixlore.dev>
References: <510420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510420#issuecomment-4262053118
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The warning message states "Consider creating a wrapper script or a desktop entry with your desired flags." but does not explain how to do that in a satisfactory way. You are deprecating a feature and telling its users to just figure out how to reimplement it themselves. This would be fine if the feature required a lot of work to maintain, but this is not the case here.
