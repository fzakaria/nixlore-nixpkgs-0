From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_31: Add patch for SRI hash formatting fix
Date: Mon, 08 Dec 2025 11:01:02 +0000
Message-ID: <468208.c3626343206@nixpkgs.nixlore.dev>
In-Reply-To: <468208@nixpkgs.nixlore.dev>
References: <468208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468208#issuecomment-3626343206
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I just confirmed locally that reverting this PR on nixpkgs master would fix that build failure (on aarch64-darwin).
