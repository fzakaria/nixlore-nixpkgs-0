From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.qiskit: 2.1.1 -> 2.2.1
Date: Tue, 07 Oct 2025 21:44:16 +0000
Message-ID: <449244.r3312033513@nixpkgs.nixlore.dev>
In-Reply-To: <449244@nixpkgs.nixlore.dev>
References: <449244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449244#pullrequestreview-3312033513
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes seem reasonable, though I haven't run/tested myself (don't have a Nix setup currently/anymore). 
Would prefer to see the tests enabled, and just disable any slow tests (e.g. with 
```nix
disabledTests = [ ... ] + lib.optionals (!withSlowTests) [ {top ~10% of slowest tests here} ];
```

Also surprised you don't need to disable some tests if ``withVisualization=false``

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
