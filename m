From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jupyterLib: init
Date: Tue, 09 Sep 2025 10:39:41 +0000
Message-ID: <440940.r3200818440@nixpkgs.nixlore.dev>
In-Reply-To: <440940@nixpkgs.nixlore.dev>
References: <440940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440940#pullrequestreview-3200818440
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Adding some more safety around kernel creation sounds good. But it doesn't need to go into `all-packages.nix` does it? I think there's been a general effort to avoid putting things there.

Can this function live alongside the kernels and be imported as a relative path? I think we discussed moving all the kernels into a single place at one point, which would make it easier to apply changes like this consistently to all of them.
