From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 25.6.1 -> 25.8
Date: Tue, 26 Aug 2025 16:52:29 +0000
Message-ID: <432804.c3224986561@nixpkgs.nixlore.dev>
In-Reply-To: <432804@nixpkgs.nixlore.dev>
References: <432804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432804#issuecomment-3224986561
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NovaViper `services.wivrn.extraPackages` added extra packages to the environment of the `wivrn-application` service, which was removed. It also has nothing to do with your issue related to NVENC and would not have fixed your issue, just build with `pkgs.wivrn.override { cudaSupport = true; }`.
