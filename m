From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/brave: system-wide brave module/options
Date: Fri, 27 Feb 2026 23:23:04 +0000
Message-ID: <469315.c3975690229@nixpkgs.nixlore.dev>
In-Reply-To: <469315@nixpkgs.nixlore.dev>
References: <469315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469315#issuecomment-3975690229
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If i add your module to my system, and I configure `programs.brave.homepageLocation` or `programs.chromium.homepageLocation`, the setting will get applied to brave. However if i configure _BOTH_ of those options at the same time, nothing gets applied. Both modules write their payload into the same json file, making it an invalid json file.
