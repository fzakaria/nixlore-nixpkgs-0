From: "erooke" <erooke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xai-sdk: init at 1.11.0
Date: Sat, 21 Feb 2026 02:32:07 +0000
Message-ID: <489510.r3834843429@nixpkgs.nixlore.dev>
In-Reply-To: <489510@nixpkgs.nixlore.dev>
References: <489510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489510#pullrequestreview-3834843429
X-GitHub-Login: erooke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As written the test suite is not running. You should include `pytestCheckHook` in `nativeBuildInputs`.
