From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpich: add dev and bin outputs
Date: Thu, 02 Apr 2026 20:25:03 +0000
Message-ID: <501334.c4180295771@nixpkgs.nixlore.dev>
In-Reply-To: <501334@nixpkgs.nixlore.dev>
References: <501334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501334#issuecomment-4180295771
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for some commit noise. I switched the test to use `mpicc` and then kept realizing I still had leftovers from using `$CC` that should be removed to truly verify that `mpicc` is doing its job.
