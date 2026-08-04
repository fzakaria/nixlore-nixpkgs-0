From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] pdfding: 1.10.0 -> 1.12.0
Date: Tue, 04 Aug 2026 10:52:33 +0000
Message-ID: <548890.c5178004819@nixpkgs.nixlore.dev>
In-Reply-To: <548890@nixpkgs.nixlore.dev>
References: <548890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548890#issuecomment-5178004819
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux for nixos tests is due to lack of resources + lack of kvm in github actions runner.

I can confirm that these tests are not flaky on a moderately powerful x86_64-linux system.
