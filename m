From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests/cosmic: move core logic into a dedicated script
Date: Tue, 12 May 2026 14:36:31 +0000
Message-ID: <519448.c4431592324@nixpkgs.nixlore.dev>
In-Reply-To: <519448@nixpkgs.nixlore.dev>
References: <519448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519448#issuecomment-4431592324
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment, the test fails because I added a new test for handling polkit degradation in the second commit.

But, once I apply `https://github.com/pop-os/cosmic-osd/commit/cb9698c8536df05b7086115a071a3d3838b245f2.patch?full_index=1` to `cosmic-osd`, this new test passes.
