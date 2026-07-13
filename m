From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcamera: 0.7.0 -> 0.7.2
Date: Mon, 13 Jul 2026 15:49:44 +0000
Message-ID: <530557.c4959843020@nixpkgs.nixlore.dev>
In-Reply-To: <530557@nixpkgs.nixlore.dev>
References: <530557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530557#issuecomment-4959843020
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, seems to be working now (bootstrapped up to libcamera-qcam) and only new dep is libyuv. Didn't dig into why, as it's a simple dependency that doesn't cause dependency cycles, so we enable stuff like that unconditionally IME.
