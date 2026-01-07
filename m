From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cerca: 0-unstable-2025-05-21 -> 0.3.3
Date: Wed, 07 Jan 2026 06:54:46 +0000
Message-ID: <453387.r3633563413@nixpkgs.nixlore.dev>
In-Reply-To: <453387@nixpkgs.nixlore.dev>
References: <453387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453387#pullrequestreview-3633563413
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* suggestion: `rev` in `fetchFromGitHub` might match a branch if it exists. I recommend using `tag` for this change.
* suggestion (non-blocking): Adding `meta.changelog` might help future reviewrs
