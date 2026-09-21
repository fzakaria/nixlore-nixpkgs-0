From: "DanConwayDev" <DanConwayDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ngit-grasp: init at 3.1.1; ngit: init at 3.1.0
Date: Mon, 21 Sep 2026 22:11:02 +0000
Message-ID: <564621.c5768224054@nixpkgs.nixlore.dev>
In-Reply-To: <564621@nixpkgs.nixlore.dev>
References: <564621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564621#issuecomment-5768224054
X-GitHub-Login: DanConwayDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iedame Thanks for the earlier review. The updated packages now pass nixpkgs-review on x86_64-linux, aarch64-linux, and aarch64-darwin: results. UCRT64 cross-compilation also passed locally. One separate local run hit an intermittent-looking test failure; that remains disclosed in the description. The PR is ready for another look.
