From: "mytagssma" <mytagssma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] btop: Security wrapper add cap perfmon+ep
Date: Wed, 31 Dec 2025 14:33:49 +0000
Message-ID: <474935.c3702309964@nixpkgs.nixlore.dev>
In-Reply-To: <474935@nixpkgs.nixlore.dev>
References: <474935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474935#issuecomment-3702309964
X-GitHub-Login: mytagssma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa are you using these overrides :
`nixpkgs.config.cudaSupport = false;
nixpkgs.config.rocmSupport = true;`
or  
`pkgs.btop.override {
  cudaSupport = false;
  rocmSupport = true;
}`
