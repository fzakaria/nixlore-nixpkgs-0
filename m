From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11: missing egl_external_platform.d JSON files
Date: Fri, 29 May 2026 17:02:39 +0000
Message-ID: <525152.c4577776561@nixpkgs.nixlore.dev>
In-Reply-To: <525152@nixpkgs.nixlore.dev>
References: <525152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525152#issuecomment-4577776561
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nvidia-x11-595.71.05`

This package only exists on unstable; if you're using it with stable nixos modules then that explains why it doesn't work.

The refactor required both changes in the package and the module, so they can't be combined across releases.
