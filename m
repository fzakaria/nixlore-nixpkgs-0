From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Get julia working on aarch64-darwin (redux)
Date: Wed, 19 Nov 2025 16:17:45 +0000
Message-ID: <434986.c3553575293@nixpkgs.nixlore.dev>
In-Reply-To: <434986@nixpkgs.nixlore.dev>
References: <434986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434986#issuecomment-3553575293
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Visually the change looks okay (after rebasing, e.g. we dropped 1.9 thus `versionAtLeast 1.10` aren't needed) but I don't have Darwin to test, maybe @wegank is interested.
