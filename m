From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.clr: introduce SimpleOpenCLSamples based impureTests
Date: Wed, 05 Nov 2025 20:48:47 +0000
Message-ID: <455559.c3493349944@nixpkgs.nixlore.dev>
In-Reply-To: <455559@nixpkgs.nixlore.dev>
References: <455559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455559#issuecomment-3493349944
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You know you can select single tests with opencl-cts?
`Release/test_basic arraycopy` from opencl-cts runs in 300 ms for me :)
For just loading a driver, clinfo would also be an option (< 200 ms for me).

I’m not opposed to package the examples if you prefer that.
