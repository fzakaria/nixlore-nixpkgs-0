From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clasp-common-lisp: 2.7.0 -> 3.0.1
Date: Sat, 22 Aug 2026 23:07:01 +0000
Message-ID: <554892.c5383074175@nixpkgs.nixlore.dev>
In-Reply-To: <554892@nixpkgs.nixlore.dev>
References: <554892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554892#issuecomment-5383074175
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! 

Clasp is not the main Common Lisp implementations from packaing Common Lisp in Nixpkgs point of view (that would be SBCL, and the second is probably SBCL's occasional bootstrap-dep ECL), so I will merge this now (to decrease the old LLVM use) and I will look into things if anyone notices any significant regression. (Hopefully not)
