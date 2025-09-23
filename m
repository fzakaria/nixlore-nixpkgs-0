From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.reditorsupport.r-syntax: init at 0.1.3
Date: Tue, 23 Sep 2025 02:32:59 +0000
Message-ID: <445246.r3255842614@nixpkgs.nixlore.dev>
In-Reply-To: <445246@nixpkgs.nixlore.dev>
References: <445246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445246#pullrequestreview-3255842614
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The two changes for the two packages should be two separate commits. Also, a `with lib.maintainers;` is probably correct (there's no reason not to use `with X;` if everything underneath it is an element of `X`!)

Code-wise everything still LGTM
