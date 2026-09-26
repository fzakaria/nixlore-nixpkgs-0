From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: petsc (rocm)
Date: Sat, 26 Sep 2026 13:20:27 +0000
Message-ID: <566900.c5846602076@nixpkgs.nixlore.dev>
In-Reply-To: <566900@nixpkgs.nixlore.dev>
References: <566900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566900#issuecomment-5846602076
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can turn off the accelerator to suppress the error, but do we then still test the right thing? 
Alternatively, one could also turn off the install check when building with HIP.
