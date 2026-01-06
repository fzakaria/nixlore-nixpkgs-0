From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasticscm-client-gui-unwrapped: 11.0.16.9791 -> 11.0.16.9843, plasticscm-client-core-unwrapped: 11.0.16.9791 -> 11.0.16.9843, plasticscm-theme: 11.0.16.9791 -> 11.0.16.9843
Date: Tue, 06 Jan 2026 15:52:50 +0000
Message-ID: <477013.c3715237218@nixpkgs.nixlore.dev>
In-Reply-To: <477013@nixpkgs.nixlore.dev>
References: <477013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477013#issuecomment-3715237218
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! The packages are currently suffering from some unforeseen reproducibility issues. It turns out `.deb` archive contains trivial metadata files that slightly changes between releases, even within the same version. See here for details: https://github.com/NixOS/nixpkgs/issues/476860#issuecomment-3715218726.

So ideally, I'll try to address that first before the packages are updated.
