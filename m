From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamma-launcher: 2.5 -> 2.6
Date: Wed, 10 Dec 2025 06:04:44 +0000
Message-ID: <469424.c3635533893@nixpkgs.nixlore.dev>
In-Reply-To: <469424@nixpkgs.nixlore.dev>
References: <469424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469424#issuecomment-3635533893
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reproduce, I deleted my gamma and anomaly folders :sweat_smile:. One of the first files to process is a 7z archive.

It works with _7zz, but it expects the binary to be named `7z`. I stole this workaround from the peazip package.
