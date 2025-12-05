From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svt-vp9: init at 0.3.1
Date: Fri, 05 Dec 2025 21:50:57 +0000
Message-ID: <467448.c3618715701@nixpkgs.nixlore.dev>
In-Reply-To: <467448@nixpkgs.nixlore.dev>
References: <467448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467448#issuecomment-3618715701
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RE: patches: I think as long as you version-gate them, it should be fine to have them in ffmpeg-full as that wouldn't break on newer versions.  
I haven't had the capacity to maintain ffmpeg this year though, so my opinion does not have any weight.

Implementation-wise, I had the idea of passing them through using a separate output or a passthrough pointing at the relevant file in the src.
