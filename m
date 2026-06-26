From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.torch: fix inductor on darwin
Date: Fri, 26 Jun 2026 15:49:06 +0000
Message-ID: <535046.c4811147080@nixpkgs.nixlore.dev>
In-Reply-To: <535046@nixpkgs.nixlore.dev>
References: <535046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535046#issuecomment-4811147080
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The broken test is somewhere in `test/torchaudio_unittest/models`. I'll update this once I have it narrowed down.

UPDATE 1: Just running `test/torchaudio_unittest/models/models_test.py` and none of the subtests causes the build to hang after reporting test results on Darwin.

UPDATE 2: Problem test found and disabled, see suggested changes.
