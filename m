From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cudaPackages_{11,12_0,12_1,12_2,12_3,12_4,12_5}: drop
Date: Mon, 18 Aug 2025 21:31:00 +0000
Message-ID: <434827.c3198489120@nixpkgs.nixlore.dev>
In-Reply-To: <434827@nixpkgs.nixlore.dev>
References: <434827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434827#issuecomment-3198489120
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but since it’s been broken since December

`python313Packages.tensorflow-bin` is broken as tensorflow `2.19.0` does not support `python 3.13`. `python312Packages.tensorflow-bin` is still fine.

Anyway, all good regarding this PR :)
