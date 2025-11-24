From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stylance-cli: 0.7.1 -> 0.7.2
Date: Mon, 24 Nov 2025 08:25:28 +0000
Message-ID: <464450.c3569485085@nixpkgs.nixlore.dev>
In-Reply-To: <464450@nixpkgs.nixlore.dev>
References: <464450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464450#issuecomment-3569485085
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, I tested this on x86_64-linux.

The issue also exists outside of the nix package. I opened an issue upstream (https://github.com/basro/stylance-rs/issues/25). I don't know the usual way nixpkgs handles package updates with upstream bugs. Since this is a significant regression I think this should not be merged right now.
