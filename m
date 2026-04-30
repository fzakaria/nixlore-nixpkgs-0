From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wivrn: consider splitting NVENC support from full cudatoolkit/cudaSupport
Date: Thu, 30 Apr 2026 02:41:36 +0000
Message-ID: <514926.c4349322045@nixpkgs.nixlore.dev>
In-Reply-To: <514926@nixpkgs.nixlore.dev>
References: <514926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514926#issuecomment-4349322045
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the toolkit and `CUDA_TOOLKIT_ROOT_DIR` flag and didnt have any problems. I think we should remove those instead of adding the flag but I'll see what Sapphire has to say
