From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: satisfactorymodmanager
Date: Wed, 03 Sep 2025 21:31:56 +0000
Message-ID: <437439.c3250878663@nixpkgs.nixlore.dev>
In-Reply-To: <437439@nixpkgs.nixlore.dev>
References: <437439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437439#issuecomment-3250878663
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you really want to: instead of a bisect, you could just check the before and after of the node_22 version bump (since it's very likely the culprit)
