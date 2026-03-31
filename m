From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: Failed to start Container Device Interface (CDI) for Nvidia generator
Date: Tue, 31 Mar 2026 10:23:36 +0000
Message-ID: <504939.c4161554567@nixpkgs.nixlore.dev>
In-Reply-To: <504939@nixpkgs.nixlore.dev>
References: <504939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504939#issuecomment-4161554567
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `failed to initialize NVML: Driver/library version mismatch`

This is a transient error and (unfortunately) pretty standard with Nvidia tooling. As @bddvlpr said, should be gone after a reboot, as then the kernel module and userland drivers should be in sync version-wise.
