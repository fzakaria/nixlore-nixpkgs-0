From: "remix7531" <remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocqPackages.vst-ora: init at 1.2.1
Date: Thu, 05 Nov 2026 21:15:22 +0000
Message-ID: <579337.c6669745417@nixpkgs.nixlore.dev>
In-Reply-To: <579337@nixpkgs.nixlore.dev>
References: <579337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579337#issuecomment-6669745417
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl, pinging you for a review of #579337, #582830 and #583210, as none has a default reviewer.

VST-ORA is needed for VST3 / VST-on-Iris. VCFloat is needed for VSTlib, which I plan to package in a future PR.

Bignums builds fine. The Darwin failure looks like an upstream interval issue and also happens with a relaxed sandbox.

This is my second ping about rocqPackages. Let me know if that is OK
