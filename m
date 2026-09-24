From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segger-jlink: 952 -> 970
Date: Thu, 24 Sep 2026 23:24:31 +0000
Message-ID: <556357.r5311415587@nixpkgs.nixlore.dev>
In-Reply-To: <556357@nixpkgs.nixlore.dev>
References: <556357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556357#pullrequestreview-5311415587
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry for keeping you waiting. I checked all five hashes against the Segger downloads and they match. After building `segger-jlink` or `segger-jlink-headless` on `x86_64-linux`, `JLinkExe` now reports V9.70. 

While 9.80 has been released in the meantime, feel free to update this further or alternative I will follow up with a bump separately after merging.

LGTM!

Reviewed-by: FlorianFranzen <FlorianFranzen@users.noreply.github.com>
