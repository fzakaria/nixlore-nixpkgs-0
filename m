From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: nvidia container runtime (--gpus all) broken on NixOS 25.11 and master
Date: Thu, 29 Jan 2026 17:28:14 +0000
Message-ID: <467809.c3819164337@nixpkgs.nixlore.dev>
In-Reply-To: <467809@nixpkgs.nixlore.dev>
References: <467809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467809#issuecomment-3819164337
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@talyz thanks for checking! I would avoid downgrading because of this, I’d rather find the root cause and contribute a fix or check if it’s something related to our own setup in NixOS. 

I am bumping new versions as they are released to see if these crashes are fixed. Have to double check again. 

In the meantime, you have the escape hatch of using `hardware.nvidia-container-toolkit.package`. I know it’s not ideal, but going back without fully understanding who and when are prone to this crash sounds a worse solution in my opinion.
