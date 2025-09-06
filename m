From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lixPackageSets.lix_2_9{1,2}: drop
Date: Sat, 06 Sep 2025 13:19:54 +0000
Message-ID: <426260.c3262145511@nixpkgs.nixlore.dev>
In-Reply-To: <426260@nixpkgs.nixlore.dev>
References: <426260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426260#issuecomment-3262145511
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you can’t really evaluate NixOS anyway since whether evaluation succeeds or fails depends on the exact configuration. Checking the hashes of all the tests would work, I guess, but it’s expensive. A reactive approach seems more viable to me. It’s still nice to catch hash‐compatibility breaks when it’s convenient, though.
