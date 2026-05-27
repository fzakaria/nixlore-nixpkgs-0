From: "Aitanuqui" <Aitanuqui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/plasma6: Auto rotate screen does not work
Date: Wed, 27 May 2026 17:39:26 +0000
Message-ID: <518448.c4557042252@nixpkgs.nixlore.dev>
In-Reply-To: <518448@nixpkgs.nixlore.dev>
References: <518448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518448#issuecomment-4557042252
X-GitHub-Login: Aitanuqui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this issue from [this commit](https://gitlab.freedesktop.org/hadess/iio-sensor-proxy/-/commit/04e068c3ee9630da9e5818637aaa79cc11ad3ffb). I was using the previous commit in NixOS-25.11, which used the version 3.8 from io-sensor-proxy, but somehow autoscreen is working again with NixOS-26.05 and io-sensor-proxy v3.9.

My device is an Acer Spin 313-51N.
