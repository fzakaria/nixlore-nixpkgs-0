From: "VincentVanlaer" <VincentVanlaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Fri, 20 Feb 2026 17:41:16 +0000
Message-ID: <452306.c3936250524@nixpkgs.nixlore.dev>
In-Reply-To: <452306@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#issuecomment-3936250524
X-GitHub-Login: VincentVanlaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The adapter had two issues for me:

- `-nostdlibinc` was missing in the arguments that needs to be removed
- Arguments read in from files (the `@filename` thing) have all commas escaped (these can occur for example with `-Wl`. Either these need to be unescaped or written out again to a file.
