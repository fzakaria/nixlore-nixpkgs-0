From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: disable on darwin (tests failure)
Date: Sun, 26 Oct 2025 17:11:26 +0000
Message-ID: <455868.r3381225697@nixpkgs.nixlore.dev>
In-Reply-To: <455868@nixpkgs.nixlore.dev>
References: <455868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455868#pullrequestreview-3381225697
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If there is a problem with individual tests and they cannot be fixed, disable them individually in the `disabledTestFiles` attr until the derivation builds. Just disabling the entire platform is far too coarse.
