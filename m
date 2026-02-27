From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/brave: system-wide brave module/options
Date: Fri, 27 Feb 2026 05:48:01 +0000
Message-ID: <469315.c3970942813@nixpkgs.nixlore.dev>
In-Reply-To: <469315@nixpkgs.nixlore.dev>
References: <469315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469315#issuecomment-3970942813
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just in case, I did go and verify what happens if you drop two json configs in the same file. Brave doesn't parse it, it ignores the file.

Hello so I'm not sure what you're trying to do but refer to my example (https://gist.github.com/2hexed/a9aadd6b16b9d55a34d07acd5e7e417a) I use Chrome's and Brave's policy all together with one file as shown in my module PR. This is currently working for me - please try and let me know if you have any trouble.

With that said I even have Chrome, Chromium and Brave declared (I have PRs for this as well) in my configuration and they work as expected without interfering one another.
