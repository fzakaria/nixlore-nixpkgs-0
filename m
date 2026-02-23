From: "dragove" <dragove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Mon, 23 Feb 2026 02:37:35 +0000
Message-ID: <431371.c3942216510@nixpkgs.nixlore.dev>
In-Reply-To: <431371@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#issuecomment-3942216510
X-GitHub-Login: dragove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dingtalk on Linux has been updated to version 8.1.0.6021101
on arch linux [AUR](https://aur.archlinux.org/packages/dingtalk-bin), users found the new version crashed with its own libgbm. remove the bundled lib makes it working normally.
