From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passt: 2025_09_11.6cbcccc -> 2025_09_19.623dbf6
Date: Tue, 07 Oct 2025 13:26:39 +0000
Message-ID: <446823.c3376893288@nixpkgs.nixlore.dev>
In-Reply-To: <446823@nixpkgs.nixlore.dev>
References: <446823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446823#issuecomment-3376893288
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I strongly recommend to perform this update.

Well, I'm a bit biased here, as this release contains several improvements that I contributed myself, which are very relevant if you run passt with QEMU virtual machines and want to be able to restart the passt and QEMU instances (i.e. the network connector and the VM itself) independently from each other.

See also:

* https://passt.top/passt/log/?qt=range&q=2025_09_11.6cbcccc..1f22fde
* https://passt.top/passt/commit/?id=e2920e36f65f333af5d217933dc04f32947bb028
