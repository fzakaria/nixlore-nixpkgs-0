From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbao: patch to allow in-store plugin binaries
Date: Mon, 27 Apr 2026 21:35:00 +0000
Message-ID: <513848.c4330596272@nixpkgs.nixlore.dev>
In-Reply-To: <513848@nixpkgs.nixlore.dev>
References: <513848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513848#issuecomment-4330596272
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to approve this. I think the check is overly paranoid. It wouldn't matter if it was removed entirely. As the path in the config is set by a trusted user - typically root. And if you can't trust root, your system is broken anyway.

Furthermore, it looks like the config has the sha256sum, which means this is still somewhat paranoid.
