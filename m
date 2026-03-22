From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system/activation: use structuredAttrs instead of passAsFile
Date: Sun, 22 Mar 2026 14:43:14 +0000
Message-ID: <498925.r3988202688@nixpkgs.nixlore.dev>
In-Reply-To: <498925@nixpkgs.nixlore.dev>
References: <498925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498925#pullrequestreview-3988202688
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Isn't passAsFile used to avoid "argument list too long" error on big closures?

Is passAsFile incompatible with structuredAttrs? (I get the feeling that this PR conflates two different concepts.)
