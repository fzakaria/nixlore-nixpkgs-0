From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix clang builds
Date: Tue, 14 Oct 2025 17:08:51 +0000
Message-ID: <449689.c3402857474@nixpkgs.nixlore.dev>
In-Reply-To: <449689@nixpkgs.nixlore.dev>
References: <449689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449689#issuecomment-3402857474
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to emily on Matrix, “the LLVM update added `__builtin_sincos` or something”. This paired with a [meson bug](https://github.com/mesonbuild/meson/issues/3740) causes the false positive.

Maybe backporting this MR will be a better fix? https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/5531
