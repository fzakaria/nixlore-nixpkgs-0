From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: crashes in libgallium on aarch64-linux
Date: Wed, 03 Dec 2025 15:13:22 +0000
Message-ID: <466417.c3607342949@nixpkgs.nixlore.dev>
In-Reply-To: <466417@nixpkgs.nixlore.dev>
References: <466417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466417#issuecomment-3607342949
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've reverted on 25.11, I'd rather not revert on unstable given so far all the crashes have been on mostly-experimental platforms.
