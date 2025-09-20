From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 140.0.7339.127 -> 140.0.7339.185
Date: Sat, 20 Sep 2025 18:50:58 +0000
Message-ID: <443869.c3315170462@nixpkgs.nixlore.dev>
In-Reply-To: <443869@nixpkgs.nixlore.dev>
References: <443869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443869#issuecomment-3315170462
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this on sway either. This is not nearly enough data to help you. Also, I agree with @networkException that you should not revert a zero day fix.

In case you are using some mix of `chromium --enable-features=`, please note that there is a reason why certain features are not enabled by default.
