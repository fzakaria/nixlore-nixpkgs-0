From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kaleido: remove sbcl dependency (!!!)
Date: Thu, 23 Oct 2025 20:52:42 +0000
Message-ID: <454818.c3439120829@nixpkgs.nixlore.dev>
In-Reply-To: <454818@nixpkgs.nixlore.dev>
References: <454818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454818#issuecomment-3439120829
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running nixpkgs-review. I've got a kaleido rewrite for 1.0 (which should be able to be built from source, yay!) in my backlog but as long as this doesn't cause any issues I'm happy to approve this now.

kaleido is used by plotly, which is responsible for most of the rebuilds. IIRC the number is on the order of ~120 packages.
