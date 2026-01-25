From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bitsandbytes: fix cuda build
Date: Sun, 25 Jan 2026 04:08:10 +0000
Message-ID: <483507.c3795932028@nixpkgs.nixlore.dev>
In-Reply-To: <483507@nixpkgs.nixlore.dev>
References: <483507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483507#issuecomment-3795932028
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually for `python3Packages.bitsandbytes` you only need to patch `cuda_nvcc`,   `cuda_crt` was needed for something else in my env
