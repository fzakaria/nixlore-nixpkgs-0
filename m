From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: 0.4.52 -> 0.5.0
Date: Thu, 27 Nov 2025 14:31:15 +0000
Message-ID: <462777.c3586176511@nixpkgs.nixlore.dev>
In-Reply-To: <462777@nixpkgs.nixlore.dev>
References: <462777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462777#issuecomment-3586176511
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We will almost certainly need to introduce a mdbook_0_5 variant because we build old Nix versions that would otherwise break. Thus we need to keep mdbook_0_4 around at least for the next 4 Nix releases unless Nix backports the change to their old versions.
