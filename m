From: "rfay" <rfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: make docker-buildx available
Date: Mon, 02 Mar 2026 03:19:41 +0000
Message-ID: <494539.r3873883519@nixpkgs.nixlore.dev>
In-Reply-To: <494539@nixpkgs.nixlore.dev>
References: <494539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494539#pullrequestreview-3873883519
X-GitHub-Login: rfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This seems like a pretty limited workaround. Environment variables are always questionable, and here we're inventing one just for DDEV. It's important to figure out what docker CLI is doing here and try to do that.
