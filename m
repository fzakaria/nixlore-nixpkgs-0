From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcamera: add IMX471 sensor helper and properties for ThinkPad X9 webcam
Date: Sat, 29 Aug 2026 21:14:54 +0000
Message-ID: <516743.c5464924830@nixpkgs.nixlore.dev>
In-Reply-To: <516743@nixpkgs.nixlore.dev>
References: <516743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516743#issuecomment-5464924830
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unit cell size confirmed at 1.0µm per Sony spec.

Could you cite this? https://github.com/gdamjan/libcamera/pull/1/changes/a94f64e693d94bead6c81e97887326677f21351b from the community branch you linked has it at 1.22um. There's also https://github.com/intel/ipu6-drivers/issues/346#issuecomment-3371507666 saying it's actually 1.00um. Neither provides a source.

---

In my opinion, it would be better to wait for support to land upstream in libcamera than to maintain experimental patches in nixpkgs. You can always patch libcamera in your own config.
