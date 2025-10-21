From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iroh: Split into multiple packages
Date: Tue, 21 Oct 2025 16:08:37 +0000
Message-ID: <454240.r3361575835@nixpkgs.nixlore.dev>
In-Reply-To: <454240@nixpkgs.nixlore.dev>
References: <454240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454240#pullrequestreview-3361575835
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

That definitely won't work, the whole point of `by-name` is that the directory name corresponds to the attribute name.

You can move it out of `by-name` and use the following pattern: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#recommendation-for-new-packages-with-multiple-versions
