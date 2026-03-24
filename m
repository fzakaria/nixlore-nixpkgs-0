From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.slack-sdk: disable failing test on aarch64-darwin
Date: Tue, 24 Mar 2026 19:58:53 +0000
Message-ID: <502578.c4120988864@nixpkgs.nixlore.dev>
In-Reply-To: <502578@nixpkgs.nixlore.dev>
References: <502578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502578#issuecomment-4120988864
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `krr`, which depends on `slack-sdk`, fails because `slack-sdk` tests fail on `aarch64-darwin`.
https://github.com/NixOS/nixpkgs/pull/498992#issuecomment-4062632634
