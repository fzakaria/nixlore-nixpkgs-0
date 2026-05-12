From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfyaml: fixed building issues
Date: Tue, 12 May 2026 13:43:12 +0000
Message-ID: <515614.c4431092462@nixpkgs.nixlore.dev>
In-Reply-To: <515614@nixpkgs.nixlore.dev>
References: <515614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515614#issuecomment-4431092462
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philocalyst while you're squashing that, you may as well also correct `libfyaml: patch for pthread "none required" issues` to say `libfyaml: patch for libm "none required" issues` instead.

(I'm sorry it's taking so many back-and-forths to get this through; hopefully in your future PRs you'll have an easier time now that you know how to properly deal with hashes in fixed-output derivations.)
