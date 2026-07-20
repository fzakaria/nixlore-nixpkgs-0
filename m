From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gridtracker2: map fails to render when using Electron versions > 39
Date: Mon, 20 Jul 2026 19:04:09 +0000
Message-ID: <543656.c5026086954@nixpkgs.nixlore.dev>
In-Reply-To: <543656@nixpkgs.nixlore.dev>
References: <543656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543656#issuecomment-5026086954
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To my shock, I discovered that the upstream project's active main branch is still using Electron 35—a version that reached end-of-life months ago. This caused the `archlinuxcn` repository build to fail because that version had already been removed; I really should have checked my emails sooner.

To make matters worse, the upstream project has disabled the issue tracker, so it might take me some time to submit a merge request.
