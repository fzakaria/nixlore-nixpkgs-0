From: "eprovst" <eprovst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix update script for multiviewer-for-f1 enable GPU acceleration and update to v2.16.1
Date: Tue, 10 Nov 2026 10:42:36 +0000
Message-ID: <579987.c6765265100@nixpkgs.nixlore.dev>
In-Reply-To: <579987@nixpkgs.nixlore.dev>
References: <579987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579987#issuecomment-6765265100
X-GitHub-Login: eprovst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might as well do a bit more work: some newer features require GPU acceleration, which was not yet available in the way it was packaged. As an added bonus playback should now put less strain on the system. In the meantime there have also been a few more upstream updates so I bumped the version.
