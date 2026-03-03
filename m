From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/brave: system-wide brave module/options
Date: Tue, 03 Mar 2026 00:41:23 +0000
Message-ID: <469315.c3987873758@nixpkgs.nixlore.dev>
In-Reply-To: <469315@nixpkgs.nixlore.dev>
References: <469315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469315#issuecomment-3987873758
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Config: https://gist.github.com/2hexed/a9aadd6b16b9d55a34d07acd5e7e417a

This snippet references the setting `programs.chromium.policies`, which doesn't exist.
I wonder if there's something different about your local dev environment making it act differently to mine.
If i change it to chromium.extraOpts, it results in the invalid json policy file.
