From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] applyPatches: to extendMkDerivation, fix meta.position [v2]
Date: Fri, 13 Feb 2026 20:56:16 +0000
Message-ID: <489874.c3899414542@nixpkgs.nixlore.dev>
In-Reply-To: <489874@nixpkgs.nixlore.dev>
References: <489874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489874#issuecomment-3899414542
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No since they are equivalent. Writing `phases = "thing1 thing2 thing3";` and `phases = ["thing1" "thing2" "thing3"]` is the same without structuredAttrs.
