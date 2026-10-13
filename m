From: "pcressant" <pcressant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brltty: add polkit support
Date: Tue, 13 Oct 2026 06:05:04 +0000
Message-ID: <544333.c6139375833@nixpkgs.nixlore.dev>
In-Reply-To: <544333@nixpkgs.nixlore.dev>
References: <544333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544333#issuecomment-6139375833
X-GitHub-Login: pcressant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

This PR has been waiting for review since July, and all CI checks are now passing.

The missing Polkit support prevents Orca from accessing BRLTTY through BrlAPI on affected NixOS systems. The proposed fix has been tested with a real Braille display.

Could a nixpkgs maintainer familiar with BRLTTY or staging-nixos take a look, or point us to the appropriate reviewer?

Thanks!
