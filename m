From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mesa
Date: Thu, 02 Oct 2025 07:42:58 +0000
Message-ID: <447936.c3359650832@nixpkgs.nixlore.dev>
In-Reply-To: <447936@nixpkgs.nixlore.dev>
References: <447936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447936#issuecomment-3359650832
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, why don't you test that patch?  Apparently it's changing code which we don't use on the Hydra's platforms, so I don't see any issue in applying it even before it gets merged upstream.
