From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbz: init at 1.2.2
Date: Fri, 20 Mar 2026 15:04:21 +0000
Message-ID: <498106.c4098775257@nixpkgs.nixlore.dev>
In-Reply-To: <498106@nixpkgs.nixlore.dev>
References: <498106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498106#issuecomment-4098775257
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just built manually to test it out. I'm on a RHEL10 box rather than a NixOS one and it seems to work okay save for a few linking errors that I couldn't resolve quickly (libasound_pcm_pipewire.so missing so I couldn't play anything back. Likely has to do with the RHEL10 box itself and I wouldn't say this problem needs to be solved here at all.)

I'll try this out on a NixOS box sometime this weekend.
