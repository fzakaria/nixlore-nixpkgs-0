From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: nsys-ui: No such file or directory
Date: Fri, 24 Oct 2025 18:09:38 +0000
Message-ID: <445783.c3444317999@nixpkgs.nixlore.dev>
In-Reply-To: <445783@nixpkgs.nixlore.dev>
References: <445783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445783#issuecomment-3444317999
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you be able to give them a try with https://github.com/NixOS/nixpkgs/pull/437723? I was able to build and run `nsys-ui` (though I did get a warning about OpenGL and I don't have any samples handle to profile or otherwise use to test this).
