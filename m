From: "mikegerber" <mikegerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vscode 1.144.0
Date: Wed, 11 Nov 2026 22:54:34 +0000
Message-ID: <584492.c6809065096@nixpkgs.nixlore.dev>
In-Reply-To: <584492@nixpkgs.nixlore.dev>
References: <584492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584492#issuecomment-6809065096
X-GitHub-Login: mikegerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is with nixos-26.05, not unstable. However, the faulty upgrade to 1.444.0 seems to have been reverted (#585279) in release-26.05, but is not in nixos-26.05 yet.
