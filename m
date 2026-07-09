From: "Hayao0819" <Hayao0819@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-psw: 2.27 -> 2.29; nixos/aesmd: update
Date: Thu, 09 Jul 2026 04:01:46 +0000
Message-ID: <524479.c4921446037@nixpkgs.nixlore.dev>
In-Reply-To: <524479@nixpkgs.nixlore.dev>
References: <524479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524479#issuecomment-4921446037
X-GitHub-Login: Hayao0819
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review. I've updated the PR following your #505172 and comments — please take another look.

I tested on an Azure DCsv3 host (Standard_DC4s_v3): it installs on NixOS under QEMU (enclave operation itself is unverified there, since SGX isn't available under QEMU), and I confirmed enclave build and startup on Azure Ubuntu with Determinate Nix.

I also had an LLM go over it closely, and I think it's likely fine. Thanks in advance for the re-review.
