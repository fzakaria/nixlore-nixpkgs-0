From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python314Packages.lerobot: `error: tensorflow-bin: unsupported configuration: x86_64-linux_314`
Date: Tue, 07 Jul 2026 09:41:45 +0000
Message-ID: <537794.c4902378399@nixpkgs.nixlore.dev>
In-Reply-To: <537794@nixpkgs.nixlore.dev>
References: <537794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537794#issuecomment-4902378399
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is normal. As the error message points out, `lerobot` depends on `tensorflow` which is not available for Python 3.14 (see https://github.com/tensorflow/tensorflow/issues/102890).
Consider using Python 3.13 until `tensorflow` starts supporting 3.14.
