From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appflowy: 0.10.0 -> 0.10.1
Date: Sun, 19 Oct 2025 08:20:55 +0000
Message-ID: <453427.r3354125742@nixpkgs.nixlore.dev>
In-Reply-To: <453427@nixpkgs.nixlore.dev>
References: <453427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453427#pullrequestreview-3354125742
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for contributing and keeping appflowy updated :+1:! There is just 2 minor details that would be nice to fix:
1. Could you please add the link to the release notes in the commit description.
2. `curl` is no longer needed in the build (from times to times, for weird reason, appflowy requires it in order to build :shrug:).

Otherwise it builds and runs well (with or without curl :wink:)!
