From: "zhjie" <zhjie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: fix Darwin build
Date: Sun, 21 Jun 2026 09:41:21 +0000
Message-ID: <533825.c4761556428@nixpkgs.nixlore.dev>
In-Reply-To: <533825@nixpkgs.nixlore.dev>
References: <533825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533825#issuecomment-4761556428
X-GitHub-Login: zhjie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ref: #533639 (please add this reference to the PR body, since the discussion there adds relevant context)


Thanks for the feedback. 

Fixing the Zig compiler infrastructure in nixpkgs to support swift/xcodebuild is a widespread issue that is beyond the scope of this PR. The reality is that without this patch, this package remains completely broken on macOS. 

This PR is a practical workaround to make it buildable for macOS users today. Regarding #533639, I chose not to engage in that thread due to the dismissive and unconstructive tone of the discussion there, which does not foster a welcoming environment for contributors trying to fix long-standing bugs.

Since I do not have the bandwidth to dive into the deep nixpkgs-wide Zig compiler infrastructure changes, I will leave this PR here as a working stopgap for anyone who needs this package on macOS immediately. If the maintainers prefer to wait for a perfect upstream compiler fix and leave the package broken in the meantime, feel free to close this PR.
