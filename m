From: "cryptk" <cryptk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocm-runtime: backport CWSR/stack kernel discovery patch
Date: Wed, 11 Feb 2026 22:51:52 +0000
Message-ID: <489098.c3887676128@nixpkgs.nixlore.dev>
In-Reply-To: <489098@nixpkgs.nixlore.dev>
References: <489098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489098#issuecomment-3887676128
X-GitHub-Login: cryptk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok I have my gfx1151 system running with these patches. I currently have Ollama running and Frigate using it to generate genai descriptions of the recorded clips. It depends on how much activity there is in front of my house for how long it takes for the GPU to die, but worst case, should have a good idea if it helped if it's still functional tomorrow. I've never seen it make it past a few hours without Ollama falling through to running the models on the CPU because the GPU stopped.

I'll also work on getting ComfyUI set back up, that was able to replicate the issue quite consistently (to the point that I removed it because it was almost non-functional).
