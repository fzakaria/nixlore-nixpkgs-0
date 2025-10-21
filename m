From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test failure: opensshTest
Date: Tue, 21 Oct 2025 08:21:14 +0000
Message-ID: <453782.c3425370417@nixpkgs.nixlore.dev>
In-Reply-To: <453782@nixpkgs.nixlore.dev>
References: <453782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453782#issuecomment-3425370417
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux also has some additional flaky errors.  Probably as multiple of them showed in the logs in the initial post, so I had to retry the job even after this fix: https://hydra.nixos.org/build/310351856#tabs-buildsteps  (or maybe the aarch64 machine is just more busy / more prone to this flakiness)
