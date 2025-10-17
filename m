From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.holistic-trace-analysis: fix tests on Darwin
Date: Fri, 17 Oct 2025 04:19:45 +0000
Message-ID: <452716.c3413810091@nixpkgs.nixlore.dev>
In-Reply-To: <452716@nixpkgs.nixlore.dev>
References: <452716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452716#issuecomment-3413810091
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x86_64-darwin failure appears to be transient infrastructure trouble, likely related to the extreme slowness of the GitHub Actions runner today. Since Sarah already ran nixpkgs-review successfully on both platforms, we can safely conclude this is not a package issue.
