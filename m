From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtwebengine: dependent apps hang on start with GBM warning on NVIDIA
Date: Tue, 28 Apr 2026 08:09:08 +0000
Message-ID: <508998.c4333435280@nixpkgs.nixlore.dev>
In-Reply-To: <508998@nixpkgs.nixlore.dev>
References: <508998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508998#issuecomment-4333435280
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be an issue specific to the 595 open-source kernel module.
I tested the proprietary kernel module version 595.58.03 and the open-source kernel module version 590.48.01, and neither reproduced the issue. However, the issue did occur when I used versions 595.45.04 and 595.58.03.
