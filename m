From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 4.12.0 -> 4.13.0
Date: Tue, 13 Jan 2026 23:29:27 +0000
Message-ID: <479136.c3747011270@nixpkgs.nixlore.dev>
In-Reply-To: <479136@nixpkgs.nixlore.dev>
References: <479136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479136#issuecomment-3747011270
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing `hal_intrin128.*_CPP_EMULATOR` tests on linux may be down to a workaround not being enabled for GCC15 https://github.com/opencv/opencv/blob/fe38fc608f6acb8b68953438a62305d8318f4fcd/modules/ts/include/opencv2/ts/ts_gtest.h#L21320-L21325  O0 was set to fix the same failure for GCC14 but not >14. No GCC bug linked as far as I can see. Was originally raised as https://github.com/opencv/opencv/issues/25674
