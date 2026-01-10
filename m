From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: 1.5.0 -> 2.3.0
Date: Sat, 10 Jan 2026 16:18:37 +0000
Message-ID: <465183.r3647028893@nixpkgs.nixlore.dev>
In-Reply-To: <465183@nixpkgs.nixlore.dev>
References: <465183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465183#pullrequestreview-3647028893
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We can't merge this like this, because since stirling-pdf 2.0 building without the `-PbuildWithFrontend=true` flag will create a headless module.
