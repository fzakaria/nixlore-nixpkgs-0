From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] objfw: 1.3.2 -> 1.4.1; add an option for ssl support; enable darwin
Date: Wed, 17 Sep 2025 07:44:19 +0000
Message-ID: <441043.c3301714597@nixpkgs.nixlore.dev>
In-Reply-To: <441043@nixpkgs.nixlore.dev>
References: <441043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441043#issuecomment-3301714597
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This points to `CODESIGN` being set to the empty string. codesign is looked for during configure and part of the macOS SDK.

@Midar - thanks for the assistance. Does this mean that `CODESIGN` needs to be set to a valid signing identity for ObjFW to build on macOS? If so, I might have to disable darwin support for now because I believe that isn't an option for the NixOS builders
