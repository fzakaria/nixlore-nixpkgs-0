From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kgeotag: 1.8.0-unstable-2025-07-25 -> 1.8.0-unstable-2025-11-01 (fix crash on startup)
Date: Fri, 31 Oct 2025 16:51:16 +0000
Message-ID: <456815.r3405207289@nixpkgs.nixlore.dev>
In-Reply-To: <456815@nixpkgs.nixlore.dev>
References: <456815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456815#pullrequestreview-3405207289
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Issue is reproducible and this does fix it. The commit and PR should be renamed to `kgeotag: fix crash on startup`, but other than that it LGTM.

cc @cimm @K900, just an FYI that #430298 seems to have broken `kgeotag`
