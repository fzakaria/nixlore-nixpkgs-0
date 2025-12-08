From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy{,Packages}: move into python Packages
Date: Mon, 08 Dec 2025 18:21:01 +0000
Message-ID: <468955.c3628416512@nixpkgs.nixlore.dev>
In-Reply-To: <468955@nixpkgs.nixlore.dev>
References: <468955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468955#issuecomment-3628416512
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These get moved from `mopidyPackages` into `pythonPackages`, mainly to create a better overriding interface and to reduce the amount of minor package sets we have flying around in nixpkgs.

`buildPythonApplication` is mainly for applications that have an executable, and `buildPythonPackage` is mainly for python modules that you import.
