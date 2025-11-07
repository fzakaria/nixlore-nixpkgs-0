From: "rprospero" <rprospero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sasview: 5.0.6 -> 6.1.1
Date: Fri, 07 Nov 2025 10:56:13 +0000
Message-ID: <449089.r3432775756@nixpkgs.nixlore.dev>
In-Reply-To: <449089@nixpkgs.nixlore.dev>
References: <449089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449089#pullrequestreview-3432775756
X-GitHub-Login: rprospero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not entirely sure what you changed in the rebase, but SasView is now finding tinycc on its own.

I have run tests on sasview and confirm that the following are working:

1. 3D plotting during Shape2Sas
2. Fitting models
3. Compiling models at runtime
4. Detecting and running PyOpenCL

Essentially, both the basics of SasView and the most fragile subsystems are working!

Reviewed-by: rprospero <rprospero@users.noreply.github.com>
