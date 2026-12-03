From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kani: init at 0.67.0
Date: Thu, 03 Dec 2026 04:42:19 +0000
Message-ID: <465718.c7367955404@nixpkgs.nixlore.dev>
In-Reply-To: <465718@nixpkgs.nixlore.dev>
References: <465718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465718#issuecomment-7367955404
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a PR to build from source in #596902.
This PR packages kani-verifier which as a wrapper to install Kani but does not itself include compiler or driver which is why it downloads more packages at runtime.
