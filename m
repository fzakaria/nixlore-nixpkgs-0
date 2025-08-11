From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_6: init 3.6.4
Date: Mon, 11 Aug 2025 14:31:04 +0000
Message-ID: <430436.c3175125175@nixpkgs.nixlore.dev>
In-Reply-To: <430436@nixpkgs.nixlore.dev>
References: <430436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430436#issuecomment-3175125175
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it won't ruin everything. Unlike some groups of packages, instances of etcd are all in the top level, meaning they can be directly referenced in other `callPackage` calls
