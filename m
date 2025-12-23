From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.saxpy: passthru.gpuCheck -> passthru.tests.runOnGpu.gpuCheck
Date: Tue, 23 Dec 2025 12:27:02 +0000
Message-ID: <472663.c3686473298@nixpkgs.nixlore.dev>
In-Reply-To: <472663@nixpkgs.nixlore.dev>
References: <472663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472663#issuecomment-3686473298
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my impl I was scanning for `gpuCheck`s both under leaves and under leaves' `tests.*`

Understood. Can we assume that `gpuCheck` instances will be under `passthru` at least?
