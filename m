From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: 1.1.8 -> 1.2.0
Date: Sun, 30 Nov 2025 13:29:54 +0000
Message-ID: <466441.r3521289905@nixpkgs.nixlore.dev>
In-Reply-To: <466441@nixpkgs.nixlore.dev>
References: <466441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466441#pullrequestreview-3521289905
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The updated version of the CLI works, but recent versions of `qmk_firmware` also need to have `dos2unix` added to `propagatedBuildInputs` (`qmk doctor` check for that and flags its absence as a major problem).

Reviewed-by: sigprof <sigprof@users.noreply.github.com>
