From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Sun, 12 Oct 2025 21:41:08 +0000
Message-ID: <448456.c3395387214@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3395387214
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kitt3120 What GPU? If AMD, I assume this is an AMD issue (I use Resolve with Nvidia, and have also done basic testing on an Intel iGPU). Perhaps there is some lib missing in the FHS env, or on the host in `hardware.graphics.extraPackages`?
