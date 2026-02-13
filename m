From: "francois-caddet" <francois-caddet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocm-runtime: backport CWSR/stack kernel discovery patch
Date: Fri, 13 Feb 2026 09:03:09 +0000
Message-ID: <489098.c3895768950@nixpkgs.nixlore.dev>
In-Reply-To: <489098@nixpkgs.nixlore.dev>
References: <489098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489098#issuecomment-3895768950
X-GitHub-Login: francois-caddet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works well here too.
Before this patch, I was not able to run ollama without crashes. Now it's close to the vulkan version. Just to be sure I will check tonight if I'm realy using the rocm backend because I couldn't notice the difference in my quick tries of this morning.
