From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goconvey: fix build with Go 1.25+
Date: Mon, 16 Feb 2026 12:55:05 +0000
Message-ID: <490992.c3908355760@nixpkgs.nixlore.dev>
In-Reply-To: <490992@nixpkgs.nixlore.dev>
References: <490992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490992#issuecomment-3908355760
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think using a patch with the correct dependency update is usually the cleaner solution here, see for example [5c37f4d](https://github.com/NixOS/nixpkgs/commit/5c37f4d02a7a964039e88d05a4aa918e8f3f0f2e). We try to minimize vendored in-tree files and opening such a change as PR upstream is also good practice.

Make sense, will try to update today.
