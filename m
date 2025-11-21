From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nvidia-container-toolkit: wait for all device nodes to be present"
Date: Fri, 21 Nov 2025 14:08:52 +0000
Message-ID: <463702.c3563176564@nixpkgs.nixlore.dev>
In-Reply-To: <463702@nixpkgs.nixlore.dev>
References: <463702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463702#issuecomment-3563176564
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/cuda-maintainers @SomeoneSerge We need to merge this one; it doesn't make sense to try to debug this for the benefit we get for this patch (the original patch I mean, the one we are reverting). We can revisit that at a later time or when someone can actively provide feedback and has the hardware to test etc.

Sorry everyone for the breakage.
