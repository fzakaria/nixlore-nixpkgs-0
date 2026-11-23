From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: enable tests
Date: Mon, 23 Nov 2026 22:04:59 +0000
Message-ID: <592215.c7115301769@nixpkgs.nixlore.dev>
In-Reply-To: <592215@nixpkgs.nixlore.dev>
References: <592215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592215#issuecomment-7115301769
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, good call. I forgot we now have a decent way to disable individual meson tests. We probably should eventually go through all packages with meson in native inputs and check disabled and see if we can flip them. I'll take a look at this tomorrow.
