From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] Revert "curl: enable c-ares"
Date: Tue, 18 Nov 2025 19:06:56 +0000
Message-ID: <462707.c3549160122@nixpkgs.nixlore.dev>
In-Reply-To: <462707@nixpkgs.nixlore.dev>
References: <462707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462707#issuecomment-3549160122
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be unaffected by #462883, as it just fixes a bug with c-ares. This PR disables c-ares support by default (again) to fix various regressions this has caused
