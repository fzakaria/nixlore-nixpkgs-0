From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dbus-fast: fix tests on darwin
Date: Tue, 30 Jun 2026 06:59:06 +0000
Message-ID: <535453.c4840723417@nixpkgs.nixlore.dev>
In-Reply-To: <535453@nixpkgs.nixlore.dev>
References: <535453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535453#issuecomment-4840723417
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review results (partial)

Ran nixpkgs-review on this PR via GitHub Actions: https://github.com/cohei/nixpkgs-review-gha/actions/runs/28292042833

- **aarch64-darwin: success.** The affected packages built fine on Darwin, which is the platform this PR fixes.
- **x86_64-linux / aarch64-linux: did not complete.** This change rebuilds 1001-2500 packages on Linux, so both jobs hit the 6-hour GitHub Actions limit and were cancelled. As a result the automated report job never ran, so no result was posted automatically.
