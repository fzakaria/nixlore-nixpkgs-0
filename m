From: "dvershinin" <dvershinin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gixy: 0.1.21 -> 0.2.54, switch upstream to maintained gixy-ng fork
Date: Mon, 28 Sep 2026 16:03:46 +0000
Message-ID: <527083.c5873819316@nixpkgs.nixlore.dev>
In-Reply-To: <527083@nixpkgs.nixlore.dev>
References: <527083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527083#issuecomment-5873819316
X-GitHub-Login: dvershinin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Fixed upstream in dvershinin/gixy@ead00fe (test now accepts the 3.14 wording); disabled that test here until the next release. Built and tested locally against python314. The lycheeLinkCheck.network failure looks unrelated (network test pulled in via nginx passthru tests).
