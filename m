From: "AlexAntonik" <AlexAntonik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbil*: license asl20 -> asl20 AND lgpl21Only
Date: Thu, 01 Oct 2026 14:06:05 +0000
Message-ID: <568990.c5933124719@nixpkgs.nixlore.dev>
In-Reply-To: <568990@nixpkgs.nixlore.dev>
References: <568990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568990#issuecomment-5933124719
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand it, if the code contains a license header specifying `either version 3 of the License, or (at your option) any later version` that clearly implies the "or later" (plus) variant. Similarly, if the license is explicitly stated,  `License: LGPLv2.1 and Apache 2.0` - then it is clearly the specific version only. However, if there are no such indications in the code itself and only a license file is present, the ideal approach is to ask upstream (or check for existing issues). Otherwise IMO, treating it as "only" is the safer bet, since the "plus" variant encompasses the "only" version.
