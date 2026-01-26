From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: linux_6_18.modules: vxlan.ko NT_GNU_BUILD_ID
Date: Mon, 26 Jan 2026 10:01:15 +0000
Message-ID: <483932.c3798762107@nixpkgs.nixlore.dev>
In-Reply-To: <483932@nixpkgs.nixlore.dev>
References: <483932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483932#issuecomment-3798762107
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it really seems _only_ the `NT_GNU_BUILD_ID` is different, similar to #436703. Reproduced this on an aarch64 rpi5, though unsure if that's relevant.
