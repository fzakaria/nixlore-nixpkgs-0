From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smithy-cli: init at 1.61.0
Date: Mon, 06 Oct 2025 18:30:48 +0000
Message-ID: <443536.r3306365672@nixpkgs.nixlore.dev>
In-Reply-To: <443536@nixpkgs.nixlore.dev>
References: <443536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443536#pullrequestreview-3306365672
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Non-exhaustive review, just some of the things I noticed.

Didn't review everything since the source for smithy-cli seems to be available [in the repo](https://github.com/smithy-lang/smithy/tree/main/smithy-cli), can we not build it ourselves instead of using prebuilt files? [Nothing else in nixpkgs](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+binaryNativeCode+-unfree&type=code) uses binary blobs if source code is available.
