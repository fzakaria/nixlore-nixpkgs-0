From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: Use runtime instruction dispatch for massive speedups
Date: Sun, 17 May 2026 21:41:54 +0000
Message-ID: <518204.c4472597093@nixpkgs.nixlore.dev>
In-Reply-To: <518204@nixpkgs.nixlore.dev>
References: <518204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518204#issuecomment-4472597093
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which I didn't fully get, and the one where I said "I do not understand this point".

upstream enables these flags for vulkan, rocm, cuda, and a few others, but they do not enable it for cann and openvino.

what i was getting was to check if the target IS  {vulkan, rocm, cuda} and enable it for that, this way if we add new targets like I was pointing to in the new PR then they will have to add it manually. different targets may conflict with overly aggressive default options, for example on intel (openvino) it would be actually be pointless, but yourself and sandro may once again have a different opinion on this matter
